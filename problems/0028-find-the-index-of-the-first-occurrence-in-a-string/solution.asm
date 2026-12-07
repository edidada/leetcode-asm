; LeetCode 28. Find the Index of the First Occurrence in a String
; int strStr(char *haystack, char *needle)
; 逐起点暴力匹配，needle 为空返回 0。
;
; System V AMD64 ABI

default rel

section .text
global strStr
strStr:
    movzx   edx, byte [rsi]
    test    edx, edx
    jz      .empty
    xor     ecx, ecx
.outer:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .none
    xor     r8d, r8d
.inner:
    movzx   edx, byte [rsi + r8]
    test    edx, edx
    jz      .found
    mov     r10, rcx
    add     r10, r8
    movzx   eax, byte [rdi + r10]
    cmp     eax, edx
    jne     .next
    inc     r8d
    jmp     .inner
.next:
    inc     ecx
    jmp     .outer
.found:
    mov     eax, ecx
    ret
.none:
    mov     eax, -1
    ret
.empty:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
