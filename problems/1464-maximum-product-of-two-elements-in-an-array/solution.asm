; LeetCode 1464. Maximum Product of Two Elements in an Array
; int maxProduct(int *nums, int numsSize)
; 找出数组中最大的两个数 a、b，答案 = (a - 1) * (b - 1)。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxProduct
maxProduct:
    mov     r8d, -1                 ; largest
    mov     r9d, -1                 ; second largest
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, r8d
    jle     .try_second
    mov     r9d, r8d
    mov     r8d, eax
    jmp     .next
.try_second:
    cmp     eax, r9d
    jle     .next
    mov     r9d, eax
.next:
    inc     ecx
    jmp     .loop

.done:
    dec     r8d
    dec     r9d
    mov     eax, r8d
    imul    eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
