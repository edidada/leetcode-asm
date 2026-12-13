; 786. K-th Smallest Prime Fraction
; int *kthSmallestPrimeFraction(int *arr, int arrSize, int k, int *returnSize)
; 对答案分数二分，双指针统计 <= mid 的分数个数并记录其中最接近 mid 的一个。
default rel
section .rodata
align 8
half786: dq 0x3FE0000000000000
section .bss
align 32
res786: resd 4
section .text
global kthSmallestPrimeFraction
kthSmallestPrimeFraction:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56
    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, edx
    mov     [rsp + 40], rcx
    xor     eax, eax
    mov     [rsp], rax
    mov     rax, 0x3FF0000000000000
    mov     [rsp + 8], rax
    mov     r10d, 0
.it:
    cmp     r10d, 80
    jge     .itd
    movsd   xmm0, [rsp]
    addsd   xmm0, [rsp + 8]
    mulsd   xmm0, [rel half786]
    movsd   [rsp + 32], xmm0
    xor     ebp, ebp
    mov     dword [rsp + 16], 0
    mov     dword [rsp + 20], 1
    mov     ebx, 1
    xor     r15d, r15d
.il:
    lea     eax, [r15 + 1]
    cmp     ebx, eax
    jge     .jm
    mov     ebx, eax
.jm:
    cmp     ebx, r13d
    jge     .wd
    movsxd  rax, r15d
    mov     eax, [r12 + rax*4]
    cvtsi2sd xmm1, eax
    movsxd  rcx, ebx
    mov     ecx, [r12 + rcx*4]
    cvtsi2sd xmm2, ecx
    mulsd   xmm2, [rsp + 32]
    comisd  xmm1, xmm2
    jbe     .wd
    inc     ebx
    jmp     .jm
.wd:
    cmp     ebx, r13d
    jge     .inext
    mov     eax, r13d
    sub     eax, ebx
    add     ebp, eax
    movsxd  rax, r15d
    mov     eax, [r12 + rax*4]
    imul    eax, [rsp + 20]
    movsxd  rcx, ebx
    mov     ecx, [r12 + rcx*4]
    imul    ecx, [rsp + 16]
    cmp     eax, ecx
    jle     .inext
    movsxd  rax, r15d
    mov     eax, [r12 + rax*4]
    mov     [rsp + 16], eax
    movsxd  rcx, ebx
    mov     ecx, [r12 + rcx*4]
    mov     [rsp + 20], ecx
.inext:
    inc     r15d
    mov     eax, r13d
    dec     eax
    cmp     r15d, eax
    jl      .il
    cmp     ebp, r14d
    jl      .small
    movsd   xmm0, [rsp + 32]
    movsd   [rsp + 8], xmm0
    mov     eax, [rsp + 16]
    mov     [rsp + 24], eax
    mov     eax, [rsp + 20]
    mov     [rsp + 28], eax
    jmp     .cont
.small:
    movsd   xmm0, [rsp + 32]
    movsd   [rsp], xmm0
.cont:
    inc     r10d
    jmp     .it
.itd:
    lea     rax, [rel res786]
    mov     ecx, [rsp + 24]
    mov     [rax], ecx
    mov     ecx, [rsp + 28]
    mov     [rax + 4], ecx
    mov     rcx, [rsp + 40]
    mov     dword [rcx], 2
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits