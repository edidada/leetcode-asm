; LeetCode 2580. Count Ways to Group Overlapping Ranges
; int countWays(int **ranges, int rangesSize, int *rangesColSize)
; 按左端点排序后合并相交区间，得到 g 个互不重叠的组。每个组可以自由地
; 分到第一段或第二段，所以答案为 2^g mod 1e9+7。用快速幂计算。
;
; System V AMD64 ABI: rdi = ranges, esi = rangesSize, rdx = rangesColSize

default rel

section .bss
align 8
cw_arr:
    resq 100005

section .text
global countWays
countWays:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    lea     r14, [rel cw_arr]
    xor     ecx, ecx
.copy:
    cmp     ecx, r13d
    jge     .copied
    mov     rax, qword [r12 + rcx*8]
    mov     qword [r14 + rcx*8], rax
    inc     ecx
    jmp     .copy
.copied:
    mov     rdi, r14
    mov     esi, r13d
    call    hs_ranges

    xor     ebx, ebx                ; 组数
    xor     ebp, ebp                ; 当前下标
.merge:
    cmp     ebp, r13d
    jge     .merged
    mov     r8, qword [r14 + rbp*8]
    mov     r10d, dword [r8 + 4]    ; 当前组的右端点
    inc     ebp
.inner:
    cmp     ebp, r13d
    jge     .group_done
    mov     r8, qword [r14 + rbp*8]
    mov     eax, dword [r8]         ; 下一个区间的左端点
    cmp     eax, r10d
    jg      .group_done             ; 与当前组不相交
    mov     eax, dword [r8 + 4]
    cmp     eax, r10d
    jle     .inner_next
    mov     r10d, eax               ; 扩展右端点
.inner_next:
    inc     ebp
    jmp     .inner
.group_done:
    inc     ebx
    jmp     .merge
.merged:
    mov     rdi, 1                  ; 结果
    mov     r8d, 2
    mov     r9d, 1000000007
    mov     ecx, ebx
.pw:
    test    ecx, ecx
    jz      .pw_done
    test    ecx, 1
    jz      .square
    mov     rax, rdi
    imul    rax, r8
    xor     edx, edx
    div     r9
    mov     rdi, rdx
.square:
    mov     rax, r8
    imul    rax, rax
    xor     edx, edx
    div     r9
    mov     r8, rdx
    shr     ecx, 1
    jmp     .pw
.pw_done:
    mov     rax, rdi
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; rg_sift(int **a, int n, int i) —— 按区间左端点比较的大顶堆下沉
rg_sift:
    mov     esi, esi
    mov     edx, edx
.outer:
    mov     eax, edx
    add     eax, eax
    inc     eax
    cmp     eax, esi
    jge     .done
    mov     r8d, eax
    lea     r9d, [rax + 1]
    cmp     r9d, esi
    jge     .cmp
    mov     r10, qword [rdi + r9*8]
    mov     r11, qword [rdi + rax*8]
    mov     ecx, dword [r10]
    cmp     ecx, dword [r11]
    jle     .cmp
    mov     r8d, r9d
.cmp:
    mov     r10, qword [rdi + rdx*8]
    mov     r11, qword [rdi + r8*8]
    mov     ecx, dword [r11]
    cmp     ecx, dword [r10]
    jle     .done
    mov     r9, qword [rdi + rdx*8]
    mov     qword [rdi + rdx*8], r11
    mov     qword [rdi + r8*8], r9
    mov     edx, r8d
    jmp     .outer
.done:
    ret

; hs_ranges(int **a, int n) —— 按左端点升序堆排序
hs_ranges:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12, rdi
    mov     r13d, esi
    mov     ebx, r13d
    sar     ebx, 1
    dec     ebx
.build:
    cmp     ebx, 0
    jl      .built
    mov     rdi, r12
    mov     esi, r13d
    mov     edx, ebx
    call    rg_sift
    dec     ebx
    jmp     .build
.built:
    mov     ebp, r13d
    dec     ebp
.extract:
    cmp     ebp, 0
    jle     .done
    mov     rax, qword [r12]
    mov     rcx, qword [r12 + rbp*8]
    mov     qword [r12], rcx
    mov     qword [r12 + rbp*8], rax
    mov     rdi, r12
    mov     esi, ebp
    xor     edx, edx
    call    rg_sift
    dec     ebp
    jmp     .extract
.done:
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
