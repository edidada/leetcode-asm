; LeetCode 374. Guess Number Higher or Lower
; int guessNumber(int n)
; 二分猜数字。
;
; System V AMD64 ABI: edi = n, 返回值 eax

default rel

extern guess

section .text
global guessNumber
guessNumber:
    mov     ecx, 1
    mov     edx, edi
.loop:
    cmp     ecx, edx
    jg      .none
    mov     r8d, edx
    sub     r8d, ecx
    shr     r8d, 1
    add     r8d, ecx
    push    r8
    mov     edi, r8d
    call    guess wrt ..plt
    pop     r8
    test    eax, eax
    jz      .found
    js      .lower
    lea     ecx, [r8 + 1]
    jmp     .loop
.lower:
    lea     edx, [r8 - 1]
    jmp     .loop
.found:
    mov     eax, r8d
    ret
.none:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits