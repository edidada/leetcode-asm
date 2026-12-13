; LeetCode 1758. Minimum Changes To Make Alternating Binary String
; int minOperations(char *s)
; 两种交替模式（首位 0 / 首位 1）各自统计不符位置数，取较小者。

default rel

section .text
global minOperations
minOperations:
    xor     ecx, ecx                ; 下标
    xor     eax, eax                ; 与 "0101..." 不符的个数
.loop:
    movzx   edx, byte [rdi+rcx]
    test    dl, dl
    jz      .done
    mov     esi, ecx
    and     esi, 1
    add     esi, '0'
    cmp     edx, esi
    je      .next
    inc     eax
.next:
    inc     ecx
    jmp     .loop
.done:
    ; 另一种模式的不符数 = 长度 - eax
    mov     edx, ecx
    sub     edx, eax
    cmp     eax, edx
    jle     .out
    mov     eax, edx
.out:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits