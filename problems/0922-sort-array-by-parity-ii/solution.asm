; LeetCode 922. Sort Array By Parity II
; int *sortArrayByParityII(int *nums, int numsSize, int *returnSize)
; 偶数下标放偶数，奇数下标放奇数，双指针交换错位元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .text
global sortArrayByParityII
sortArrayByParityII:
    mov     dword [rdx], esi
    xor     ecx, ecx                ; even index
    mov     r8d, 1                  ; odd index

.loop:
    cmp     ecx, esi
    jge     .done
    cmp     r8d, esi
    jge     .done

.find_even:
    cmp     ecx, esi
    jge     .done
    test    dword [rdi + rcx*4], 1
    jnz     .find_odd
    add     ecx, 2
    jmp     .find_even

.find_odd:
    cmp     r8d, esi
    jge     .done
    test    dword [rdi + r8*4], 1
    jz      .swap
    add     r8d, 2
    jmp     .find_odd

.swap:
    mov     eax, dword [rdi + rcx*4]
    mov     r9d, dword [rdi + r8*4]
    mov     dword [rdi + rcx*4], r9d
    mov     dword [rdi + r8*4], eax
    add     ecx, 2
    add     r8d, 2
    jmp     .loop

.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
