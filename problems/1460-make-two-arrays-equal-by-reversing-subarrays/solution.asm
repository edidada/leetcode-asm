; LeetCode 1460. Make Two Arrays Equal by Reversing Subarrays
; bool canBeEqual(int *target, int targetSize, int *arr, int arrSize)
; 只要两个数组包含相同的值（每个值的出现次数一致）就能通过翻转子数组互相转换。
; 用 1..1000 的计数数组比较。
;
; System V AMD64 ABI: rdi = target, esi = targetSize,
;                     rdx = arr, ecx = arrSize

default rel

section .bss
align 4
equal_counts:
    resd 1001

section .text
global canBeEqual
canBeEqual:
    cmp     esi, ecx
    jne     .false

    lea     r8, [rel equal_counts]
    xor     eax, eax
.zero:
    cmp     eax, 1001
    jge     .count_init
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.count_init:
    xor     eax, eax
.add_loop:
    cmp     eax, esi
    jge     .sub_init
    mov     r9d, dword [rdi + rax*4]
    inc     dword [r8 + r9*4]
    inc     eax
    jmp     .add_loop

.sub_init:
    xor     eax, eax
.sub_loop:
    cmp     eax, ecx
    jge     .check_init
    mov     r9d, dword [rdx + rax*4]
    dec     dword [r8 + r9*4]
    inc     eax
    jmp     .sub_loop

.check_init:
    xor     eax, eax
.check:
    cmp     eax, 1001
    jge     .true
    cmp     dword [r8 + rax*4], 0
    jne     .false
    inc     eax
    jmp     .check

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
