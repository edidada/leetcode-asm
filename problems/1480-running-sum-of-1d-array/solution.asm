; LeetCode 1480. Running Sum of 1d Array
; int *runningSum(int *nums, int numsSize, int *returnSize)
; 原地计算前缀和并返回原数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .text
global runningSum
runningSum:
    mov     dword [rdx], esi
    mov     rax, rdi
    test    esi, esi
    jle     .done
    mov     r9d, dword [rdi]        ; prefix
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    add     r9d, dword [rdi + rcx*4]
    mov     dword [rdi + rcx*4], r9d
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
