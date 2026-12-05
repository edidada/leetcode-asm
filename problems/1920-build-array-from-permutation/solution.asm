; LeetCode 1920. Build Array from Permutation
; int *buildArray(int *nums, int numsSize, int *returnSize)
; result[i] = nums[nums[i]]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
build_array_buffer:
    resd 1000

section .text
global buildArray
buildArray:
    lea     r8, [rel build_array_buffer]
    mov     dword [rdx], esi
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    mov     r9d, dword [rdi + rax*4]
    mov     dword [r8 + rcx*4], r9d
    inc     ecx
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
