; LeetCode 3931. Check Adjacent Digit Differences
; bool isAdjacentDiffAtMostTwo(char *s)
; 逐位比较相邻数字，差值绝对值大于 2 立即返回 false。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global isAdjacentDiffAtMostTwo
isAdjacentDiffAtMostTwo:
    movzx   r8d, byte [rdi]
    xor     ecx, ecx
.loop:
    movzx   eax, byte [rdi + rcx + 1]
    test    eax, eax
    jz      .yes
    sub     eax, r8d
    mov     edx, eax
    neg     edx
    cmp     eax, 0
    jge     .abs
    mov     eax, edx
.abs:
    cmp     eax, 2
    jg      .no
    movzx   r8d, byte [rdi + rcx + 1]
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits