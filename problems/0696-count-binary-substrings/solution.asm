; LeetCode 696. Count Binary Substrings
; int countBinarySubstrings(char *s)
;
; 按连续相同字符分组，累加相邻两组长度的较小值。

default rel

section .text

global countBinarySubstrings
countBinarySubstrings:
    xor     eax, eax
    xor     ecx, ecx
    mov     edx, 1
    mov     r8d, 1
.loop:
    movzx   r9d, byte [rdi + r8]
    test    r9d, r9d
    jz      .done
    movzx   r10d, byte [rdi + r8 - 1]
    cmp     r9d, r10d
    jne     .change
    inc     edx
    jmp     .after
.change:
    mov     ecx, edx
    mov     edx, 1
.after:
    mov     r10d, ecx
    cmp     r10d, edx
    jle     .min
    mov     r10d, edx
.min:
    add     eax, r10d
    inc     r8d
    jmp     .loop
.done:
    ret
