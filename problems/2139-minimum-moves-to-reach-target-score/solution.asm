; LeetCode 2139. Minimum Moves to Reach Target Score
; int minMovesTarget(int target, int maxDoubles)
; 从 target 倒推：还有翻倍次数时，偶数优先减半，奇数先减一；
; 翻倍次数用完后只能一路减到 1。

default rel

section .text
global minMovesTarget
minMovesTarget:
    xor     eax, eax                ; moves

.loop:
    cmp     edi, 1
    jle     .done
    test    esi, esi
    jz      .no_double
    test    edi, 1
    jz      .halve
    dec     edi
    inc     eax
    jmp     .loop

.halve:
    shr     edi, 1
    dec     esi
    inc     eax
    jmp     .loop

.no_double:
    lea     eax, [rax + rdi - 1]
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
