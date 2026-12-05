; LeetCode 977. Squares of a Sorted Array
; int *sortedSquares(int *nums, int numsSize, int *returnSize)
; 双指针从两端取绝对值较大的平方，从结果数组末尾向前填。
; 输入已排序，平方后最大值一定出现在两端。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
align 4
squares_buffer:
    resd 10000

section .text
global sortedSquares
sortedSquares:
    lea     r8, [rel squares_buffer]
    mov     dword [rdx], esi
    xor     r9d, r9d                ; left = 0
    lea     r10d, [rsi - 1]         ; right = n - 1
    mov     r11d, r10d              ; write = n - 1

.loop:
    cmp     r9d, r10d
    jg      .done
    mov     eax, dword [rdi + r9*4]
    imul    eax, eax
    mov     ecx, dword [rdi + r10*4]
    imul    ecx, ecx
    cmp     eax, ecx
    jle     .take_right
    mov     dword [r8 + r11*4], eax
    inc     r9d
    jmp     .next

.take_right:
    mov     dword [r8 + r11*4], ecx
    dec     r10d

.next:
    dec     r11d
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
