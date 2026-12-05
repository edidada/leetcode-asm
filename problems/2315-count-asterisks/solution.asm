; LeetCode 2315. Count Asterisks
; int countAsterisks(char *s)
; 遍历字符串，统计不在竖线 | 对之间的星号数量。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countAsterisks
countAsterisks:
    xor     eax, eax                ; result
    xor     ecx, ecx                ; 0 = 竖线外, 1 = 竖线内

.loop:
    movzx   edx, byte [rdi]
    test    dl, dl
    jz      .done
    cmp     dl, '|'
    je      .toggle
    test    ecx, ecx
    jnz     .next
    cmp     dl, '*'
    jne     .next
    inc     eax
    jmp     .next

.toggle:
    xor     ecx, 1

.next:
    inc     rdi
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
