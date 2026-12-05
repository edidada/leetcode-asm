; LeetCode 3498. Reverse Degree of a String
; int reverseDegree(char *s)
; 对每个字符计算 (26 - (c - 'a')) * (i + 1) 并累加。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global reverseDegree
reverseDegree:
    xor     eax, eax                ; sum = 0
    xor     ecx, ecx                ; i = 0

.loop:
    movzx   edx, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    sub     edx, 'a'
    mov     r8d, 26
    sub     r8d, edx                ; 26 - (c - 'a')
    lea     edx, [rcx + 1]          ; i + 1
    imul    r8d, edx
    add     eax, r8d
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
