; LeetCode 3605. Minimum Stability Factor of Array
; int minStable(int *nums, int numsSize, int maxC)
; 稳定性因子 = 最长稳定子数组（gcd >= 2）的长度。
; 可以修改至多 maxC 个元素（改成 1 即可破坏所有包含它的子数组）。
;
; 二分答案 d（允许的最长稳定长度）。判断“能否让长度 >= d+1 的稳定子数组消失”：
; 对每个长度为 d+1 且 gcd >= 2 的窗口，若还没有被修改点覆盖，就在窗口右端点修改。
; 这是区间选点的经典贪心，一定最优。
;
; 窗口 gcd 用 gcd 稀疏表 O(1) 查询。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = maxC

default rel

section .bss
align 8
st:     resd 1800090

section .text
; 判断长度 L 的窗口能否全部被 <= maxC 次修改破坏；edi = L
; 返回 eax = 1/0
check_len:
    mov     ecx, edi
    dec     ecx                     ; r = L - 1
    xor     ebx, ebx                ; 修改次数
    mov     r9d, -1                 ; 最近一次修改位置
.loop:
    cmp     ecx, r12d
    jge     .ok

    ; l = r - L + 1
    mov     r10d, ecx
    sub     r10d, edi
    inc     r10d

    ; j = floor(log2(L)), p2 = 2^j
    mov     r8d, edi
    bsr     r8d, r8d
    mov     edx, ecx
    mov     ecx, r8d
    mov     r14d, 1
    shl     r14d, cl
    mov     ecx, edx

    ; 第 j 行指针
    mov     eax, r8d
    imul    eax, r12d
    movsxd  rax, eax
    lea     r11, [r13 + rax*4]

    mov     esi, [r11 + r10*4]
    mov     eax, r10d
    add     eax, edi
    sub     eax, r14d
    mov     edx, [r11 + rax*4]

    ; gcd(esi, edx)
    mov     eax, esi
.gcd:
    test    edx, edx
    jz      .gcd_done
    mov     esi, edx
    xor     edx, edx
    div     esi
    mov     eax, esi
    jmp     .gcd
.gcd_done:
    cmp     eax, 2
    jl      .skip
    cmp     r9d, r10d
    jge     .skip                  ; 该窗口已被覆盖
    inc     ebx
    mov     r9d, ecx
    cmp     ebx, r15d
    jg      .fail
.skip:
    inc     ecx
    jmp     .loop

.ok:
    mov     eax, 1
    ret
.fail:
    xor     eax, eax
    ret

global minStable
minStable:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n
    mov     r15d, edx               ; maxC
    lea     r13, [rel st]           ; 稀疏表

    ; 第 0 行
    xor     ecx, ecx
.row0:
    cmp     ecx, r12d
    jge     .row0_done
    mov     eax, [rbx + rcx*4]
    mov     [r13 + rcx*4], eax
    inc     ecx
    jmp     .row0
.row0_done:

    ; 构建 gcd 稀疏表
    mov     dword [rsp], 1          ; half = 2^(j-1)
    mov     r14d, 1                 ; j
.row_j:
    mov     esi, [rsp]
    add     esi, esi                ; span
    cmp     esi, r12d
    jg      .built

    mov     eax, r14d
    dec     eax
    imul    eax, r12d
    movsxd  r8, eax
    shl     r8, 2                   ; 上一行字节偏移
    mov     eax, r14d
    imul    eax, r12d
    movsxd  r9, eax
    shl     r9, 2                   ; 当前行字节偏移
    lea     r10, [r13 + r8]
    lea     r11, [r13 + r9]

    mov     edi, r12d
    sub     edi, esi                ; limit = n - span
    xor     ecx, ecx
.col_j:
    cmp     ecx, edi
    jg      .next_row
    mov     eax, [r10 + rcx*4]
    mov     r8d, [rsp]
    lea     r8, [rcx + r8]
    mov     edx, [r10 + r8*4]

    ; gcd(eax, edx)
.gcd2:
    test    edx, edx
    jz      .gcd2_done
    mov     esi, edx
    xor     edx, edx
    div     esi
    mov     eax, esi
    jmp     .gcd2
.gcd2_done:
    mov     [r11 + rcx*4], eax
    inc     ecx
    jmp     .col_j

.next_row:
    shl     dword [rsp], 1
    inc     r14d
    jmp     .row_j
.built:

    ; 二分最小可行 L，答案为 L-1
    mov     dword [rsp], 1          ; lo
    lea     eax, [r12 + 1]
    mov     [rsp + 4], eax          ; hi = n + 1（一定可行）
.bs:
    mov     eax, [rsp]
    mov     edx, [rsp + 4]
    cmp     eax, edx
    jge     .bs_done
    add     eax, edx
    shr     eax, 1
    mov     [rsp + 8], eax
    mov     edi, eax
    call    check_len
    test    eax, eax
    jz      .infeasible
    mov     eax, [rsp + 8]
    mov     [rsp + 4], eax
    jmp     .bs
.infeasible:
    mov     eax, [rsp + 8]
    inc     eax
    mov     [rsp], eax
    jmp     .bs
.bs_done:
    mov     eax, [rsp]
    dec     eax

    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
