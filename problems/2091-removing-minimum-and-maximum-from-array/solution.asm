; LeetCode 2091. Removing Minimum and Maximum From Array
; int minimumDeletions(int *nums, int numsSize)
; 先找到最小值与最大值的下标，再比较三种删除方式：
; 只从左删、只从右删、两边各删一部分。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global minimumDeletions
minimumDeletions:
    mov     eax, dword [rdi]        ; min value
    xor     edx, edx                ; min index
    mov     ecx, dword [rdi]        ; max value
    xor     r8d, r8d                ; max index
    mov     r9d, 1                  ; i
.loop:
    cmp     r9d, esi
    jge     .ready
    mov     r10d, dword [rdi + r9*4]
    cmp     r10d, eax
    jge     .not_min
    mov     eax, r10d
    mov     edx, r9d
.not_min:
    cmp     r10d, ecx
    jle     .not_max
    mov     ecx, r10d
    mov     r8d, r9d
.not_max:
    inc     r9d
    jmp     .loop

.ready:
    ; lo = min(idx_min, idx_max), hi = max(...)
    mov     r9d, edx
    cmp     r9d, r8d
    cmovg   r9d, r8d
    mov     r10d, edx
    cmp     r10d, r8d
    cmovl   r10d, r8d

    lea     r11d, [r10 + 1]         ; 只从左边删
    mov     eax, esi
    sub     eax, r9d                ; 只从右边删
    cmp     r11d, eax
    cmovg   r11d, eax
    lea     eax, [r9 + 1]           ; 两边各删一部分
    add     eax, esi
    sub     eax, r10d
    cmp     r11d, eax
    cmovg   r11d, eax

    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
