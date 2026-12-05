; LeetCode 1389. Create Target Array in the Given Order
; int *createTargetArray(int *nums, int numsSize, int *index, int indexSize,
;                        int *returnSize)
; 依次把 nums[i] 插入到 index[i] 位置：先把它右侧元素整体后移一位，再写入。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = index,
;                     ecx = indexSize, r8 = returnSize

default rel

section .bss
align 4
target_buffer:
    resd 200

section .text
global createTargetArray
createTargetArray:
    lea     r9, [rel target_buffer]
    mov     dword [r8], esi         ; returnSize = numsSize
    xor     r10d, r10d              ; i

.outer:
    cmp     r10d, esi
    jge     .done
    mov     r11d, dword [rdx + r10*4] ; pos = index[i]
    mov     eax, r10d               ; shift from i

.shift:
    cmp     eax, r11d
    jle     .insert
    mov     ecx, dword [r9 + rax*4 - 4]
    mov     dword [r9 + rax*4], ecx
    dec     eax
    jmp     .shift

.insert:
    mov     eax, dword [rdi + r10*4]
    mov     dword [r9 + r11*4], eax
    inc     r10d
    jmp     .outer

.done:
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
