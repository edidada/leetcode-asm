; LeetCode 4092. Binary Digit Score
; int calculateScore(int a, int b)
; 分别统计二进制 1 的个数，按规则相乘或整除。
;
; System V AMD64 ABI: edi = a, esi = b

default rel

section .text
global calculateScore
calculateScore:
    xor     r8d, r8d                ; s1
    xor     r9d, r9d                ; s2
    mov     eax, edi
.p1:
    test    eax, eax
    jz      .p2start
    mov     ecx, eax
    and     ecx, 1
    add     r8d, ecx
    shr     eax, 1
    jmp     .p1
.p2start:
    mov     eax, esi
.p2:
    test    eax, eax
    jz      .cmp
    mov     ecx, eax
    and     ecx, 1
    add     r9d, ecx
    shr     eax, 1
    jmp     .p2
.cmp:
    cmp     r8d, r9d
    jl      .divcase
    mov     eax, r8d
    imul    eax, r9d
    ret
.divcase:
    test    r8d, r8d
    jz      .zero
    mov     eax, r9d
    xor     edx, edx
    div     r8d
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits