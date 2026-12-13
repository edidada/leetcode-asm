; LeetCode 216. Combination Sum III
; int **combinationSum3(int k, int n, int *returnSize, int **returnColumnSizes)
;
; 枚举 1..9 的 512 个子集，命中 popcount==k 且和==n 的输出。

default rel

section .bss
align 8
comb216:  resd 20*9
sizes216: resd 20
rowp216:  resq 20

section .text

global combinationSum3
combinationSum3:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12d, edi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15, rcx
    xor     ebx, ebx
    xor     ebp, ebp
.mask:
    cmp     ebx, 512
    jge     .maskd
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r10d, r10d
.bit:
    cmp     r10d, 9
    jge     .bitd
    bt      ebx, r10d
    jnc     .bitn
    inc     r8d
    lea     eax, [r10 + 1]
    add     r9d, eax
.bitn:
    inc     r10d
    jmp     .bit
.bitd:
    cmp     r8d, r12d
    jne     .maskn
    cmp     r9d, r13d
    jne     .maskn
    mov     eax, ebp
    imul    eax, eax, 36
    lea     rdi, [comb216]
    add     rdi, rax
    xor     r10d, r10d
    xor     r11d, r11d
.out:
    cmp     r10d, 9
    jge     .outd
    bt      ebx, r10d
    jnc     .outn
    lea     eax, [r10 + 1]
    mov     [rdi + r11*4], eax
    inc     r11d
.outn:
    inc     r10d
    jmp     .out
.outd:
    lea     rax, [sizes216]
    mov     [rax + rbp*4], r11d
    lea     rax, [rowp216]
    mov     [rax + rbp*8], rdi
    inc     ebp
.maskn:
    inc     ebx
    jmp     .mask
.maskd:
    mov     [r14], ebp
    lea     rax, [sizes216]
    mov     [r15], rax
    lea     rax, [rowp216]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
