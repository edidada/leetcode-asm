; LeetCode 1018. Binary Prefix Divisible By 5
; bool *prefixesDivBy5(int *nums, int numsSize, int *returnSize)
; 从左到右滚动余数：rem = (rem * 2 + bit) % 5，余数为 0 即该前缀能被 5 整除。
;
; System V AMD64 ABI

default rel

section .bss
pdb5_res:
    resb 100001

section .text
global prefixesDivBy5
prefixesDivBy5:
    mov     r9, rdx
    lea     r8, [rel pdb5_res]
    mov     dword [r9], esi
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    add     eax, eax
    add     eax, dword [rdi + rcx * 4]
    cmp     eax, 5
    jl      .store
    sub     eax, 5
.store:
    test    eax, eax
    sete    dl
    mov     byte [r8 + rcx], dl
    inc     ecx
    jmp     .loop
.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
