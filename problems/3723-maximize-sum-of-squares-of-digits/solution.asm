; LeetCode 3723. Maximize Sum of Squares of Digits
; char* maxSumOfSquares(int num, int sum)
;
default rel

section .bss
ob3:    resb 512

section .text
global maxSumOfSquares
maxSumOfSquares:
    push    rbx
    push    rbp
    push    r12
    mov     r12d, edi
    mov     r8d, esi
    lea     rdi, [rel ob3]
    mov     byte [rdi], 0
    test    r8d, r8d
    jle     .empty
    mov     eax, r8d
    xor     edx, edx
    mov     ecx, 9
    div     ecx
    mov     ebx, eax
    mov     ebp, edx
    cmp     ebx, r12d
    jg      .empty
    cmp     ebx, r12d
    jne     .build
    test    ebp, ebp
    jnz     .empty
.build:
    xor     ecx, ecx
.l:
    cmp     ecx, r12d
    jge     .ld
    cmp     ecx, ebx
    jl      .nine
    jne     .zero
    mov     eax, ebp
    add     eax, 48
    mov     [rdi + rcx], al
    jmp     .n
.nine:
    mov     byte [rdi + rcx], 57
    jmp     .n
.zero:
    mov     byte [rdi + rcx], 48
.n:
    inc     ecx
    jmp     .l
.ld:
    mov     byte [rdi + rcx], 0
.empty:
    lea     rax, [rel ob3]
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
