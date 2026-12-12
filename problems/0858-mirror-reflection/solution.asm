; LeetCode 858. Mirror Reflection
; int mirrorReflection(int p, int q)
;
; 先用 gcd 约分，再看 p/g 与 q/g 的奇偶：
; p 偶 -> 2；p 奇且 q 奇 -> 1；p 奇且 q 偶 -> 0。

section .text
global mirrorReflection
mirrorReflection:
    mov     r8d, edi
    mov     r9d, esi
.gcd:
    test    r9d, r9d
    jz      .gdone
    mov     eax, r8d
    xor     edx, edx
    div     r9d
    mov     r8d, r9d
    mov     r9d, edx
    jmp     .gcd
.gdone:
    mov     eax, edi
    xor     edx, edx
    div     r8d
    mov     r10d, eax          ; p/g
    mov     eax, esi
    xor     edx, edx
    div     r8d
    mov     r11d, eax          ; q/g
    test    r10d, 1
    jz      .two
    test    r11d, 1
    jz      .zero
    mov     eax, 1
    ret
.two:
    mov     eax, 2
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits