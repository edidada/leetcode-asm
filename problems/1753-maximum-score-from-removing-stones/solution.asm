; LeetCode 1753. Maximum Score From Removing Stones
; int maximumScore(int a, int b, int c)
; 每轮从最大的两堆各取一个石子，直到不足两堆非空。
; 先把三堆排序为 a <= b <= c，再从 b、c 中各取一个。
;
; System V AMD64 ABI: edi = a, esi = b, edx = c, 返回值 eax

default rel

section .text
global maximumScore
maximumScore:
    xor     r8d, r8d                ; score

.loop:
    ; 排序 edi <= esi <= edx
    cmp     edi, esi
    jle     .s1
    xchg    edi, esi
.s1:
    cmp     esi, edx
    jle     .s2
    xchg    esi, edx
.s2:
    cmp     edi, esi
    jle     .check
    xchg    edi, esi
.check:
    test    esi, esi
    jz      .done
    dec     esi
    dec     edx
    inc     r8d
    jmp     .loop

.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
