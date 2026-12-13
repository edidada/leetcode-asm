; LeetCode 801. Minimum Swaps To Make Sequences Increasing
; int minSwap(int *nums1, int nums1Size, int *nums2, int nums2Size)
;
; dp：keep = 第 i 位不交换时的最小交换数，swap = 第 i 位交换时的最小交换数。
; 分别用「同序不换」「交叉换」两种转移取较小值。

default rel

section .text

global minSwap
minSwap:
    xor     ebx, ebx
    mov     r11d, 1
    mov     ecx, 1
.loop:
    cmp     ecx, edx
    jge     .done
    mov     r10d, 0x7fffffff
    mov     eax, [rdi + rcx*4 - 4]
    cmp     eax, [rdi + rcx*4]
    jge     .noc1
    mov     r8d, [rsi + rcx*4 - 4]
    cmp     r8d, [rsi + rcx*4]
    jge     .noc1
    lea     r9d, [r11 + 1]
    cmp     ebx, r9d
    jg      .k1
    mov     r9d, ebx
.k1:
    mov     r10d, r9d
.noc1:
    mov     r8d, 0x7fffffff
    mov     eax, [rdi + rcx*4 - 4]
    cmp     eax, [rsi + rcx*4]
    jge     .noc2
    mov     eax, [rsi + rcx*4 - 4]
    cmp     eax, [rdi + rcx*4]
    jge     .noc2
    lea     r9d, [rbx + 1]
    cmp     r11d, r9d
    jg      .k2
    mov     r9d, r11d
.k2:
    mov     r8d, r9d
.noc2:
    mov     r11d, r8d
    mov     ebx, r10d
    inc     ecx
    jmp     .loop
.done:
    cmp     ebx, r11d
    jle     .r
    mov     ebx, r11d
.r:
    mov     eax, ebx
    ret
