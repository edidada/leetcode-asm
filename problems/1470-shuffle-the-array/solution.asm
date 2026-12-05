; LeetCode 1470. Shuffle the Array
; int *shuffle(int *nums, int numsSize, int n, int *returnSize)
; 把数组前半段和后半段交错排列：result[2i] = nums[i]，
; result[2i+1] = nums[n+i]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, edx = n,
;                     rcx = returnSize

default rel

section .bss
align 4
shuffle_buffer:
    resd 1000

section .text
global shuffle
shuffle:
    lea     r8, [rel shuffle_buffer]
    mov     dword [rcx], esi        ; returnSize = numsSize
    xor     r9d, r9d                ; i

.loop:
    cmp     r9d, edx
    jge     .done
    mov     eax, dword [rdi + r9*4]
    mov     r10d, r9d
    add     r10d, r10d              ; 2i
    mov     dword [r8 + r10*4], eax
    mov     r11d, r9d
    add     r11d, edx               ; n + i
    mov     eax, dword [rdi + r11*4]
    inc     r10d                    ; 2i + 1
    mov     dword [r8 + r10*4], eax
    inc     r9d
    jmp     .loop

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
