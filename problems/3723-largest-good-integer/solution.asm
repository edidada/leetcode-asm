; LeetCode 3723. Largest Good Integer
; char *largestGoodInteger(int num, int sum)
; 平方和随数字集中而增大，因此尽可能填 9；余数紧随其后，其余补 0，所得数同时满足位数与最大要求。
;
; System V AMD64 ABI

default rel

section .bss
align 8
lg_out:
    resb 200002

section .text
global largestGoodInteger
largestGoodInteger:
    lea     r8, [rel lg_out]
    mov     ecx, edi
    imul    ecx, ecx, 9
    cmp     ecx, esi
    jl      .impossible
    mov     eax, esi
    mov     ecx, 9
    xor     edx, edx
    div     ecx
    mov     r9d, eax
    mov     r10d, edx
    xor     ecx, ecx
.fill9:
    cmp     ecx, r9d
    jge     .rem
    mov     byte [r8 + rcx], 57
    inc     ecx
    jmp     .fill9
.rem:
    cmp     r10d, 0
    je      .zeros
    mov     eax, r10d
    add     eax, 48
    mov     byte [r8 + rcx], al
    inc     ecx
.zeros:
    cmp     ecx, edi
    jge     .done
    mov     byte [r8 + rcx], 48
    inc     ecx
    jmp     .zeros
.done:
    mov     byte [r8 + rcx], 0
    mov     rax, r8
    ret
.impossible:
    mov     byte [r8], 0
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
