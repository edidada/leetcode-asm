; LeetCode 905. Sort Array By Parity
; int *sortArrayByParity(int *nums, int numsSize, int *returnSize)
; 双指针原地交换，偶数放前面，奇数放后面。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .text
global sortArrayByParity
sortArrayByParity:
    mov     dword [rdx], esi
    xor     ecx, ecx                ; left
    lea     r8d, [rsi - 1]          ; right

.loop:
    cmp     ecx, r8d
    jge     .done
    test    dword [rdi + rcx*4], 1
    jz      .left_ok
    test    dword [rdi + r8*4], 1
    jnz     .right_odd
    mov     eax, dword [rdi + rcx*4]
    mov     r9d, dword [rdi + r8*4]
    mov     dword [rdi + rcx*4], r9d
    mov     dword [rdi + r8*4], eax
    inc     ecx
    dec     r8d
    jmp     .loop

.left_ok:
    inc     ecx
    jmp     .loop

.right_odd:
    dec     r8d
    jmp     .loop

.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
