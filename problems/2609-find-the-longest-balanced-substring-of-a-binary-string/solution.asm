; LeetCode 2609. Find the Longest Balanced Substring of a Binary String
; int findTheLongestBalancedSubstring(char *s)
; 扫描每段 0 后接 1 的连续区间，候选长度为 2*min(零个数, 一个数)。
;
; System V AMD64 ABI

default rel

section .text
global findTheLongestBalancedSubstring
findTheLongestBalancedSubstring:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, 48
    jne     .next_char
    xor     r8d, r8d
.cnt_zero:
    mov     dl, byte [rdi + rcx]
    cmp     dl, 48
    jne     .zeros_done
    inc     r8d
    inc     ecx
    jmp     .cnt_zero
.zeros_done:
    xor     r9d, r9d
.cnt_one:
    mov     dl, byte [rdi + rcx]
    cmp     dl, 49
    jne     .ones_done
    inc     r9d
    inc     ecx
    jmp     .cnt_one
.ones_done:
    cmp     r8d, r9d
    jle     .use_one
    mov     r8d, r9d
.use_one:
    add     r8d, r8d
    cmp     r8d, eax
    jle     .loop
    mov     eax, r8d
    jmp     .loop
.next_char:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
