; LeetCode 436. Find Right Interval
; int *findRightInterval(int **intervals, int n, int *colSize, int *returnSize)
; 对每个区间线性扫描其余区间，取 start >= end 且 start 最小的下标。
;
; System V AMD64 ABI: rdi = intervals, esi = n, rdx = colSize, rcx = returnSize

default rel

section .text
global findRightInterval
findRightInterval:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     [rcx], esi
    lea     r14, [rel res436]
    xor     ebx, ebx
.outer:
    cmp     ebx, r13d
    jge     .done
    movsxd  rcx, ebx
    mov     r8, [r12 + rcx*8]
    mov     r9d, [r8 + 4]
    mov     r10d, -1
    mov     r11d, 0x7fffffff
    xor     ebp, ebp
.inner:
    cmp     ebp, r13d
    jge     .innerdone
    movsxd  rcx, ebp
    mov     r8, [r12 + rcx*8]
    mov     eax, [r8]
    cmp     eax, r9d
    jl      .next
    cmp     eax, r11d
    jge     .next
    mov     r11d, eax
    mov     r10d, ebp
.next:
    inc     ebp
    jmp     .inner
.innerdone:
    movsxd  rcx, ebx
    mov     [r14 + rcx*4], r10d
    inc     ebx
    jmp     .outer
.done:
    mov     rax, r14
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
res436: resd 10005

section .note.GNU-stack noalloc noexec nowrite progbits
