; LeetCode 1365. How Many Numbers Are Smaller Than the Current Number
; int *smallerNumbersThanCurrent(int *nums, int numsSize, int *returnSize)
; 对每个元素再次扫描数组，统计比它小的元素个数，结果写入静态缓冲区。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
smaller_buffer:
    resd 500

section .text
global smallerNumbersThanCurrent
smallerNumbersThanCurrent:
    lea     r8, [rel smaller_buffer]
    mov     dword [rdx], esi        ; returnSize = numsSize
    xor     ecx, ecx                ; i

.outer:
    cmp     ecx, esi
    jge     .done
    xor     r9d, r9d                ; smaller count
    xor     r10d, r10d              ; j

.inner:
    cmp     r10d, esi
    jge     .store
    mov     eax, dword [rdi + r10*4]
    cmp     eax, dword [rdi + rcx*4]
    jge     .skip
    inc     r9d
.skip:
    inc     r10d
    jmp     .inner

.store:
    mov     dword [r8 + rcx*4], r9d
    inc     ecx
    jmp     .outer

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
