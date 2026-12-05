; LeetCode 2149. Rearrange Array Elements by Sign
; int *rearrangeArray(int *nums, int numsSize, int *returnSize)
; 正数放到偶数下标，负数放到奇数下标，保持各自相对顺序。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
; 注意：第三个参数是 returnSize，位于 rdx。

default rel

section .bss
align 4
rearrange_buffer:
    resd 200000

section .text
global rearrangeArray
rearrangeArray:
    lea     r8, [rel rearrange_buffer]
    mov     dword [rdx], esi        ; *returnSize = numsSize
    xor     r9d, r9d                ; 正数写入位置 0, 2, 4, ...
    mov     r10d, 1                 ; 负数写入位置 1, 3, 5, ...
    xor     r11d, r11d              ; 遍历下标

.loop:
    cmp     r11d, esi
    jge     .done
    mov     eax, dword [rdi + r11*4]
    test    eax, eax
    js      .negative
    mov     dword [r8 + r9*4], eax
    add     r9d, 2
    jmp     .next
.negative:
    mov     dword [r8 + r10*4], eax
    add     r10d, 2
.next:
    inc     r11d
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
