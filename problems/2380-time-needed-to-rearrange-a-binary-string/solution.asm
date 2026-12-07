; LeetCode 2380. Time Needed to Rearrange a Binary String
; int secondsToRemoveOccurrences(char *s)
; 扫描字符串，记录已经见过的 0 的个数 zeros。
; 每遇到一个前面存在 0 的 '1'，它需要向左越过这些 0：
; 该 1 的完成时间至少是 zeros，且相邻的 1 之间还要错开一秒，
; 因此 seconds = max(seconds + 1, zeros)。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global secondsToRemoveOccurrences
secondsToRemoveOccurrences:
    xor     eax, eax                ; seconds
    xor     ecx, ecx                ; zeros seen
    xor     edx, edx                ; index
.loop:
    mov     r8b, [rdi + rdx]
    test    r8b, r8b
    jz      .done
    cmp     r8b, '0'
    jne     .one
    inc     ecx
    jmp     .next
.one:
    test    ecx, ecx
    jz      .next
    inc     eax
    cmp     eax, ecx
    jge     .next
    mov     eax, ecx
.next:
    inc     edx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
