; LeetCode 2027. Minimum Moves to Convert String
; int minimumMoves(char *s)
; 贪心：遇到 'X' 就用一次操作覆盖当前位置及后两个字符，然后跳过 3 个位置。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global minimumMoves
minimumMoves:
    xor     esi, esi
.find_end:
    cmp     byte [rdi + rsi], 0
    je      .scan_start
    inc     esi
    jmp     .find_end

.scan_start:
    xor     eax, eax                ; 操作次数
    xor     ecx, ecx                ; 下标

.loop:
    cmp     ecx, esi
    jge     .done
    cmp     byte [rdi + rcx], 'X'
    jne     .next
    inc     eax
    add     ecx, 3
    jmp     .loop

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
