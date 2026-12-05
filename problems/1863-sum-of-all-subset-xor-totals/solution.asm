; LeetCode 1863. Sum of All Subset XOR Totals
; int subsetXORSum(int *nums, int numsSize)
; 所有子集异或值之和等于所有元素的按位或再乘以 2^(n-1)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global subsetXORSum
subsetXORSum:
    xor     eax, eax                ; OR of all values
    test    esi, esi
    jle     .done
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .shift
    or      eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop

.shift:
    mov     ecx, esi
    dec     ecx
    shl     eax, cl                 ; multiply by 2^(n-1)

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
