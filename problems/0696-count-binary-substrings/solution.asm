; LeetCode 696. Count Binary Substrings
; int countBinarySubstrings(char *s)
;
; 扫描连续相同字符的分组长度；只要当前组长度不超过上一组长度，
; 就说明多了一个以该位置结尾的合法子串，答案加一。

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
    jmp     .cmp
.change:
    mov     ecx, edx
    mov     edx, 1
.cmp:
    cmp     edx, ecx
    jg      .next
    inc     eax
.next:
    inc     r8d
    jmp     .loop
.done:
    ret
