; LeetCode 3216. Lexicographically Smallest String After a Swap
; char *getSmallestString(char *s)
; 最多交换一次相邻且奇偶性相同的字符。为了字典序最小，
; 找到第一个满足 s[i] > s[i+1] 且二者奇偶性相同的位置，交换后立即返回。

default rel

section .text
global getSmallestString
getSmallestString:
    mov     rax, rdi
    xor     ecx, ecx
.loop:
    mov     dl, byte [rdi + rcx + 1]
    test    dl, dl
    jz      .done
    mov     r8b, byte [rdi + rcx]
    mov     r9b, r8b
    xor     r9b, dl
    test    r9b, 1
    jnz     .next
    cmp     r8b, dl
    jle     .next
    mov     byte [rdi + rcx], dl
    mov     byte [rdi + rcx + 1], r8b
    ret
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
