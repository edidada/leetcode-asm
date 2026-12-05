; LeetCode 268. Missing Number
; int missingNumber(int *nums, int numsSize)
; 把 0..n 和数组元素全部异或，成对出现的值抵消，剩下的就是缺失值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global missingNumber
missingNumber:
    mov     eax, esi                ; start with n
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    xor     eax, ecx
    xor     eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
