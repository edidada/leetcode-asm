; LeetCode 3675. Minimum Operations to Transform String
; int minOperations(char *s)
; 某个字符 c 变成 'a' 需要 (26 - (c - 'a')) % 26 次操作；
; 由于「整体推进」可以复用，答案是出现过的字符里这个值的最大值。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global minOperations
minOperations:
    xor     eax, eax                ; 当前最大值
.loop:
    movzx   ecx, byte [rdi]
    test    ecx, ecx
    jz      .done
    sub     ecx, 97                 ; c - 'a'
    mov     edx, 26
    sub     edx, ecx
    cmp     edx, 26
    jne     .cmp
    xor     edx, edx
.cmp:
    cmp     edx, eax
    jle     .next
    mov     eax, edx
.next:
    inc     rdi
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
