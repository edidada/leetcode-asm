; LeetCode 3754. Sum and Multiply
; long long sumAndMultiply(int n)
;
default rel

section .bss
dd4:    resb 32

section .text
global sumAndMultiply
sumAndMultiply:
    push    rbx
    lea     rsi, [rel dd4]
    mov     eax, edi
    mov     r8d, 10
    xor     ecx, ecx
.dv:
    xor     edx, edx
    div     r8d
    mov     [rsi + rcx], dl
    inc     ecx
    test    eax, eax
    jnz     .dv
    xor     r9, r9
    xor     r10d, r10d
    dec     ecx
.cp:
    test    ecx, ecx
    js      .d
    movzx   edx, byte [rsi + rcx]
    dec     ecx
    test    edx, edx
    jz      .cp
    imul    r9, r9, 10
    add     r9, rdx
    add     r10d, edx
    jmp     .cp
.d:
    mov     rax, r9
    imul    rax, r10
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
