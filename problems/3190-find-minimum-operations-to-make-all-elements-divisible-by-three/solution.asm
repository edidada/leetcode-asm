; LeetCode 3190. Find Minimum Operations to Make All Elements Divisible by Three
; int minimumOperationsDiv3(int *nums, int numsSize)
; 每次可以把一个元素加一或减一，所以只需统计不能被 3 整除的元素个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minimumOperationsDiv3
minimumOperationsDiv3:
    xor     r9d, r9d                    ; operations
    xor     ecx, ecx                    ; i = 0
    mov     r8d, 3

.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    xor     edx, edx
    div     r8d
    test    edx, edx                    ; nums[i] % 3 == 0 ?
    je      .skip
    inc     r9d
.skip:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
