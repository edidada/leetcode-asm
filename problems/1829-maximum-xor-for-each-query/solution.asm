; LeetCode 1829. Maximum XOR for Each Query
; int *getMaximumXor(int *nums, int numsSize, int maximumBit, int *returnSize)
; 先求全部元素的异或和 total。第 i 个答案要使 total ^ x 最大且 x < 2^maximumBit，
; 取 x = total ^ (2^maximumBit - 1)，然后从 total 中移除 nums 末尾元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = maximumBit, rcx = returnSize

default rel

section .bss
align 4
maxxor_ans:
    resd 100000

section .text
global getMaximumXor
getMaximumXor:
    mov     [rcx], esi
    xor     eax, eax                ; total xor
    xor     r8d, r8d
.sum:
    cmp     r8d, esi
    jge     .sum_done
    xor     eax, [rdi + r8*4]
    inc     r8d
    jmp     .sum
.sum_done:
    mov     ecx, edx
    mov     r9d, 1
    shl     r9d, cl
    dec     r9d                     ; mask = 2^maximumBit - 1
    lea     r10, [rel maxxor_ans]
    xor     r8d, r8d
.loop:
    cmp     r8d, esi
    jge     .done
    mov     ecx, eax
    xor     ecx, r9d
    mov     [r10 + r8*4], ecx
    mov     ecx, esi
    sub     ecx, r8d
    dec     ecx
    xor     eax, [rdi + rcx*4]      ; 移除末尾元素
    inc     r8d
    jmp     .loop
.done:
    mov     rax, r10
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
