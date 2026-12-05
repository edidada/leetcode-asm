; LeetCode 3300. Minimum Element After Replacement With Digit Sum
; int minElement(int *nums, int numsSize)
; 对每个元素求各位数字之和，取其中的最小值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global minElement
minElement:
    mov     r10d, 0x7fffffff        ; best = INT_MAX
    xor     r8d, r8d                ; i = 0
    mov     ecx, 10                 ; 十进制除数

.loop:
    cmp     r8d, esi
    jge     .done
    mov     r9d, dword [rdi + r8*4] ; n = nums[i]
    xor     r11d, r11d              ; sum = 0

.digits:
    test    r9d, r9d
    jle     .digit_done
    mov     eax, r9d
    xor     edx, edx
    div     ecx                     ; eax = n / 10, edx = n % 10
    add     r11d, edx
    mov     r9d, eax
    jmp     .digits

.digit_done:
    cmp     r11d, r10d
    cmovl   r10d, r11d              ; best = min(best, sum)
    inc     r8d
    jmp     .loop

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
