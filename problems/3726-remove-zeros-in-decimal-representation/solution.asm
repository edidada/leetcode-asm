; LeetCode 3726. Remove Zeros in Decimal Representation
; long long removeZeros(long long n)
;
default rel

section .bss
b6:     resb 64

section .text
global removeZeros
removeZeros:
    push    rbx
    lea     rsi, [rel b6]
    mov     rax, rdi
    xor     ecx, ecx
    mov     r8, 10
.loop:
    xor     edx, edx
    div     r8
    mov     [rsi + rcx], dl
    inc     ecx
    test    rax, rax
    jnz     .loop
    xor     r9, r9
    dec     ecx
.comp:
    test    ecx, ecx
    js      .done
    movzx   edx, byte [rsi + rcx]
    dec     ecx
    test    edx, edx
    jz      .comp
    imul    r9, r9, 10
    add     r9, rdx
    jmp     .comp
.done:
    mov     rax, r9
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
