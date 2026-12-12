; LeetCode 4136. Minimum Operations to Make Array Palindromic
; int minOperations(int *nums, int n)
;
; 操作是「把所有 x 替换成 y」，等价于在数值之间做连通块合并。
; 对每一对对称位置 (nums[i], nums[n-1-i])，若两者不同就必须把它们并入同一个块；
; 每个块内若涉及 k 个不同数值，需要 k-1 次操作，全部相加即为答案。
; 因此：答案 = 参与过「不相等对」的数值个数 - 这些数值形成的连通块个数。
;
; 数值离散化用排序 + 去重 + 二分查找，连通块用按大小合并的并查集。
;
; System V AMD64 ABI: rdi = nums, esi = n

default rel

%define MAXN 100000

extern qsort

section .bss
align 4
tmp:    resd MAXN
parent: resd MAXN
used:   resb MAXN

section .text

; int cmp_int(const void *a, const void *b)
cmp_int:
    mov     eax, dword [rdi]
    mov     edx, dword [rsi]
    sub     eax, edx
    ret

; int index_of(const int *arr, int d, int v) —— 在有序去重数组中二分查找
index_of:
    xor     eax, eax                ; lo
    lea     ecx, [rsi - 1]          ; hi
.loop:
    cmp     eax, ecx
    jg      .miss
    lea     r8d, [rax + rcx]
    shr     r8d, 1
    movsxd  r9, r8d
    mov     r10d, dword [rdi + r9*4]
    cmp     r10d, edx
    je      .hit
    jl      .right
    lea     ecx, [r8 - 1]
    jmp     .loop
.right:
    lea     eax, [r8 + 1]
    jmp     .loop
.hit:
    mov     eax, r8d
    ret
.miss:
    mov     eax, -1
    ret

global minOperations
minOperations:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56
    ; [rsp+0] = i, [rsp+8] = ia, [rsp+16] = ib, [rsp+24] = a,
    ; [rsp+32] = b, [rsp+40] = 对数

    mov     rbx, rdi                ; nums
    mov     r12d, esi               ; n

    ; 拷贝并排序
    lea     rdi, [rel tmp]
    xor     eax, eax
.copy:
    cmp     eax, r12d
    jge     .copy_done
    movsxd  rcx, eax
    mov     edx, dword [rbx + rcx*4]
    mov     dword [rdi + rcx*4], edx
    inc     eax
    jmp     .copy
.copy_done:
    lea     rdi, [rel tmp]
    movsxd  rsi, r12d
    mov     edx, 4
    lea     rcx, [rel cmp_int]
    call    qsort wrt ..plt

    ; 去重
    lea     rdi, [rel tmp]
    xor     eax, eax                ; i
    xor     r13d, r13d              ; d
.dedup:
    cmp     eax, r12d
    jge     .dedup_done
    movsxd  rcx, eax
    mov     edx, dword [rdi + rcx*4]
    test    r13d, r13d
    jz      .dedup_put
    lea     esi, [r13 - 1]
    movsxd  rsi, esi
    cmp     dword [rdi + rsi*4], edx
    je      .dedup_next
.dedup_put:
    movsxd  rcx, r13d
    mov     dword [rdi + rcx*4], edx
    inc     r13d
.dedup_next:
    inc     eax
    jmp     .dedup
.dedup_done:

    ; 初始化并查集与 used 标记
    lea     rdi, [rel parent]
    lea     rsi, [rel used]
    xor     eax, eax
.init:
    cmp     eax, r13d
    jge     .init_done
    movsxd  rcx, eax
    mov     dword [rdi + rcx*4], -1
    mov     byte [rsi + rcx], 0
    inc     eax
    jmp     .init
.init_done:

    mov     dword [rsp], 0
    mov     eax, r12d
    shr     eax, 1
    mov     dword [rsp + 40], eax   ; 对称对数量

.pairs:
    mov     eax, dword [rsp]
    cmp     eax, dword [rsp + 40]
    jge     .pairs_done
    movsxd  rcx, eax
    mov     edx, dword [rbx + rcx*4]      ; a = nums[i]
    mov     dword [rsp + 24], edx
    lea     edx, [r12 - 1]
    sub     edx, eax
    movsxd  rdx, edx
    mov     edx, dword [rbx + rdx*4]      ; b = nums[n-1-i]
    mov     dword [rsp + 32], edx
    mov     eax, dword [rsp + 24]
    cmp     eax, edx
    je      .pairs_next

    lea     rdi, [rel tmp]
    mov     esi, r13d
    mov     edx, dword [rsp + 24]
    call    index_of
    mov     dword [rsp + 8], eax

    lea     rdi, [rel tmp]
    mov     esi, r13d
    mov     edx, dword [rsp + 32]
    call    index_of
    mov     dword [rsp + 16], eax

    lea     rsi, [rel used]
    movsxd  rcx, dword [rsp + 8]
    mov     byte [rsi + rcx], 1
    movsxd  rcx, dword [rsp + 16]
    mov     byte [rsi + rcx], 1

    ; 合并两个连通块
    lea     r9, [rel parent]
    mov     esi, dword [rsp + 8]
.find_a:
    movsxd  rax, esi
    mov     edx, dword [r9 + rax*4]
    test    edx, edx
    js      .find_a_done
    mov     esi, edx
    jmp     .find_a
.find_a_done:
    mov     edi, esi                ; rootA
    mov     esi, dword [rsp + 16]
.find_b:
    movsxd  rax, esi
    mov     edx, dword [r9 + rax*4]
    test    edx, edx
    js      .find_b_done
    mov     esi, edx
    jmp     .find_b
.find_b_done:
    cmp     edi, esi
    je      .pairs_next
    movsxd  rax, edi
    mov     edx, dword [r9 + rax*4]     ; -sizeA
    movsxd  rcx, esi
    mov     r8d, dword [r9 + rcx*4]     ; -sizeB
    cmp     edx, r8d
    jle     .attach_b
    ; A 更小，挂到 B 上
    mov     dword [r9 + rax*4], esi
    add     r8d, edx
    mov     dword [r9 + rcx*4], r8d
    jmp     .pairs_next
.attach_b:
    mov     dword [r9 + rcx*4], edi
    add     edx, r8d
    mov     dword [r9 + rax*4], edx

.pairs_next:
    inc     dword [rsp]
    jmp     .pairs
.pairs_done:

    ; 统计参与过的数值个数与连通块个数
    lea     r9, [rel parent]
    lea     rsi, [rel used]
    xor     r14d, r14d              ; 参与过的数值个数
    xor     r15d, r15d              ; 连通块个数
    xor     eax, eax
.count:
    cmp     eax, r13d
    jge     .count_done
    movsxd  rcx, eax
    cmp     byte [rsi + rcx], 0
    je      .count_next
    inc     r14d
    mov     edx, dword [r9 + rcx*4]
    test    edx, edx
    jns     .count_next
    inc     r15d
.count_next:
    inc     eax
    jmp     .count
.count_done:
    mov     eax, r14d
    sub     eax, r15d

    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
