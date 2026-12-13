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
    push    r12
    push    r13
    push    r14
    sub     rsp, 8
    mov     r12d, 1
    mov     r13d, edi
.loop:
    cmp     r12d, r13d
    jg      .none
    mov     r14d, r13d
    sub     r14d, r12d
    shr     r14d, 1
    add     r14d, r12d
    mov     edi, r14d
    call    guess wrt ..plt
    test    eax, eax
    jz      .found
    js      .lower
    lea     r12d, [r14 + 1]
    jmp     .loop
.lower:
    lea     r13d, [r14 - 1]
    jmp     .loop
.found:
    mov     eax, r14d
    jmp     .ret
.none:
    xor     eax, eax
.ret:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits