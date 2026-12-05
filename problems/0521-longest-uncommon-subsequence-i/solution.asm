; LeetCode 521. Longest Uncommon Subsequence I
; int findLUSlength(char *a, char *b)
; 两字符串不同时，较长者本身就是最长特殊子序列；相同时无解返回 -1。
;
; System V AMD64 ABI: rdi = a, rsi = b, 返回值 eax

default rel

section .text
global findLUSlength
findLUSlength:
    mov     rax, rdi
    mov     rdx, rsi

.compare:
    mov     cl, byte [rax]
    cmp     cl, byte [rdx]
    jne     .different
    test    cl, cl
    jz      .same
    inc     rax
    inc     rdx
    jmp     .compare

.same:
    mov     eax, -1
    ret

.different:
    xor     eax, eax
.len1:
    cmp     byte [rdi + rax], 0
    je      .len2
    inc     eax
    jmp     .len1

.len2:
    xor     edx, edx
.len2_loop:
    cmp     byte [rsi + rdx], 0
    je      .compare_len
    inc     edx
    jmp     .len2_loop

.compare_len:
    cmp     eax, edx
    cmovl   eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
