; LeetCode 2210. Count Hills and Valleys in an Array
; int countHillValley(int *nums, int numsSize)
; 先压缩掉相邻的重复元素，再统计严格大于/小于左右邻居的位置个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
hv_buf: resd 10000

section .text
global countHillValley
countHillValley:
    lea     r8, [rel hv_buf]
    xor     ecx, ecx                ; i
    xor     edx, edx                ; m
.compress:
    cmp     ecx, esi
    jge     .compressed
    mov     eax, dword [rdi + rcx*4]
    test    edx, edx
    jz      .take
    cmp     eax, dword [r8 + rdx*4 - 4]
    je      .skip
.take:
    mov     dword [r8 + rdx*4], eax
    inc     edx
.skip:
    inc     ecx
    jmp     .compress

.compressed:
    xor     eax, eax                ; 答案
    mov     ecx, 1
.loop:
    mov     r9d, edx
    dec     r9d
    cmp     ecx, r9d
    jge     .done
    mov     r10d, dword [r8 + rcx*4 - 4]
    mov     r11d, dword [r8 + rcx*4]
    mov     r9d, dword [r8 + rcx*4 + 4]

    cmp     r11d, r10d
    jle     .try_valley
    cmp     r11d, r9d
    jle     .next
    inc     eax                     ; 山峰
    jmp     .next
.try_valley:
    cmp     r11d, r10d
    jge     .next
    cmp     r11d, r9d
    jge     .next
    inc     eax                     ; 山谷
.next:
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
