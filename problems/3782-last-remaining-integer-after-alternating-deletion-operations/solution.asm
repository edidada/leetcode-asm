; LeetCode 3782. Last Remaining Integer After Alternating Deletion Operations
; long long lastInteger(long long n)
; 用首项、步长、长度模拟：从右删且长度为偶数时首项前进一格，从左删时首项不变，长度每次减半。
;
; System V AMD64 ABI

default rel

section .text
global lastInteger
lastInteger:
    mov     rax, 1
    mov     r8, 1
    xor     r9d, r9d
    mov     r10, rdi
.loop:
    cmp     r10, 1
    jle     .done
    test    r9d, r9d
    jz      .advance
    test    r10, 1
    jnz     .advance
    add     rax, r8
.advance:
    shl     r8, 1
    mov     rcx, r10
    inc     rcx
    shr     rcx, 1
    mov     r10, rcx
    xor     r9d, 1
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
