; LeetCode 2951. Find the Peaks
; int *findPeaks(int *mountain, int mountainSize, int *returnSize)
; 峰值为严格大于左右相邻元素的内部下标，遍历 1..n-2 记录到静态数组。
;
; System V AMD64 ABI: rdi = mountain, esi = mountainSize, rdx = returnSize

default rel

section .bss
align 4
peaks_result:
    resd 1000

section .text
global findPeaks
findPeaks:
    mov     r11, rdx                ; returnSize
    lea     r8, [rel peaks_result]
    xor     r9d, r9d                ; count
    mov     eax, 1                  ; index

.loop:
    lea     ecx, [rsi - 1]          ; n - 1
    cmp     eax, ecx
    jge     .done
    mov     ecx, dword [rdi + rax*4]
    mov     edx, dword [rdi + rax*4 - 4]
    cmp     ecx, edx
    jle     .next
    mov     edx, dword [rdi + rax*4 + 4]
    cmp     ecx, edx
    jle     .next
    mov     dword [r8 + r9*4], eax
    inc     r9d
.next:
    inc     eax
    jmp     .loop

.done:
    mov     dword [r11], r9d
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
