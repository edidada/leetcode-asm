; LeetCode 2765. Longest Alternating Subarray
; int alternatingSubarray(int *nums, int numsSize)
; 枚举左端点，向右扩展时要求相邻差依次为 +1, -1, +1, ...
; 长度必须大于 1，若不存在则返回 -1。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global alternatingSubarray
alternatingSubarray:
    mov     eax, -1                 ; 最长长度
    xor     ecx, ecx                ; 左端点

.outer:
    lea     edx, [rsi - 1]
    cmp     ecx, edx
    jge     .done
    mov     r8d, ecx                ; j
    mov     r9d, 1                  ; 当前长度
    mov     r10d, 1                 ; 期望的差值

.inner:
    lea     edx, [r8 + 1]
    cmp     edx, esi
    jge     .check
    mov     r11d, dword [rdi + rdx*4]
    sub     r11d, dword [rdi + r8*4]
    cmp     r11d, r10d
    jne     .check
    inc     r9d
    neg     r10d
    inc     r8d
    jmp     .inner

.check:
    cmp     r9d, 1
    jle     .next
    cmp     r9d, eax
    jle     .next
    mov     eax, r9d
.next:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
