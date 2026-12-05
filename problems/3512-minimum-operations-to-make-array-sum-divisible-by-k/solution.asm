; LeetCode 3512. Minimum Operations to Make Array Sum Divisible by K
; int minOperationsDivK(int *nums, int numsSize, int k)
; 每次操作把某个元素减 1，最少操作次数就是数组和除以 k 的余数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

default rel

section .text
global minOperationsDivK
minOperationsDivK:
    xor     eax, eax                ; sum = 0
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    add     eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop

.done:
    mov     r8d, edx                ; k
    xor     edx, edx
    div     r8d                     ; edx = sum % k
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
