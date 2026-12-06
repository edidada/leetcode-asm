; LeetCode 3726. Remove Zeros in Decimal Representation
; long long removeZeros(long long n)
; 从低位到高位取出非零数字，用乘数按位拼回，零位被跳过。
;
; System V AMD64 ABI

default rel

section .text
global removeZeros
removeZeros:
    mov     rax, rdi
    xor     r8, r8
    mov     ecx, 1
    mov     r9, 10
.loop:
    test    rax, rax
    jz      .done
    xor     edx, edx
    div     r9
    test    rdx, rdx
    jz      .next
    imul    rdx, rcx
    add     r8, rdx
    imul    rcx, r9
.next:
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
