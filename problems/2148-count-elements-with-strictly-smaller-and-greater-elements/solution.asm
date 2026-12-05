; LeetCode 2148. Count Elements With Strictly Smaller and Greater Elements
; int countElements(int *nums, int numsSize)
; 先求最小值和最大值，再统计既不等于最小值也不等于最大值的元素个数。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countElements
countElements:
    test    esi, esi
    jle     .zero
    mov     eax, dword [rdi]        ; min
    mov     edx, dword [rdi]        ; max
    xor     ecx, ecx

.minmax:
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, eax
    jge     .check_max
    mov     eax, r8d
.check_max:
    cmp     r8d, edx
    jle     .mm_next
    mov     edx, r8d
.mm_next:
    inc     ecx
    cmp     ecx, esi
    jl      .minmax

    xor     r9d, r9d                ; 结果
    xor     ecx, ecx
.count:
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, eax
    je      .c_next
    cmp     r8d, edx
    je      .c_next
    inc     r9d
.c_next:
    inc     ecx
    cmp     ecx, esi
    jl      .count
    mov     eax, r9d
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
