; LeetCode 136. Single Number
; int singleNumber(int *nums, int numsSize)
; XOR 所有元素，成对出现的数字互相抵消，剩下的就是答案。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global singleNumber
singleNumber:
    xor     eax, eax                ; result = 0
    test    esi, esi
    jle     .done
    xor     ecx, ecx

.loop:
    xor     eax, dword [rdi + rcx*4]
    inc     ecx
    cmp     ecx, esi
    jl      .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
