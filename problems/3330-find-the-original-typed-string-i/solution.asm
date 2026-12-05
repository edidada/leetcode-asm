; LeetCode 3330. Find the Original Typed String I
; int possibleStringCount(char *word)
; 每个长度为 L 的连续相同字符块可少打 0..L-1 个字符，
; 因此答案为 1 + 相邻相等字符的对数。
;
; System V AMD64 ABI: rdi = word, 返回值 eax

default rel

section .text
global possibleStringCount
possibleStringCount:
    mov     eax, 1                  ; 至少一种可能
    xor     ecx, ecx

.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    je      .done
    mov     r8b, byte [rdi + rcx + 1]
    cmp     dl, r8b
    jne     .next
    inc     eax                     ; 多一个可删字符的位置
.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
