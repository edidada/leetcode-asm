; LeetCode 3746. Minimum String Length After Balanced Removals
; int minLengthAfterRemovals(char* s)
;
default rel

section .text
global minLengthAfterRemovals
minLengthAfterRemovals:
    xor     ecx, ecx
    xor     edx, edx
.l:
    movzx   eax, byte [rdi]
    test    al, al
    jz      .d
    cmp     al, 97
    jne     .b
    inc     ecx
    jmp     .n
.b:
    inc     edx
.n:
    inc     rdi
    jmp     .l
.d:
    mov     eax, ecx
    sub     eax, edx
    test    eax, eax
    jge     .fin
    neg     eax
.fin:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
