; LeetCode 1913. Maximum Product Difference Between Two Pairs
; int maxProductDifference(int *nums, int numsSize)
; 答案 = 最大的两个数之积 - 最小的两个数之积，一遍扫描维护这四个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global maxProductDifference
maxProductDifference:
    mov     r8d, dword [rdi]        ; max1
    mov     r9d, 0                  ; max2
    mov     r10d, 0x7fffffff        ; min1
    mov     r11d, 0x7fffffff        ; min2
    xor     ecx, ecx

.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]

    cmp     eax, r8d
    jle     .try_max2
    mov     r9d, r8d
    mov     r8d, eax
    jmp     .mins

.try_max2:
    cmp     eax, r9d
    jle     .mins
    mov     r9d, eax

.mins:
    cmp     eax, r10d
    jge     .try_min2
    mov     r11d, r10d
    mov     r10d, eax
    jmp     .next

.try_min2:
    cmp     eax, r11d
    jge     .next
    mov     r11d, eax

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     eax, r8d
    imul    eax, r9d                ; max1 * max2
    mov     ecx, r10d
    imul    ecx, r11d               ; min1 * min2
    sub     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
