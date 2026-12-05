; LeetCode 3005. Count Elements With Maximum Frequency
; int maxFrequencyElements(int *nums, int numsSize)
; 统计每个值的出现次数，找出最大频次，再把所有等于最大频次的计数相加。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
frequency_counts:
    resd 101

section .text
global maxFrequencyElements
maxFrequencyElements:
    lea     r8, [rel frequency_counts]

    xor     eax, eax
.zero:
    cmp     eax, 101
    jge     .count
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .zero

.count:
    xor     ecx, ecx                ; index
    xor     r9d, r9d                ; max frequency
.count_loop:
    cmp     ecx, esi
    jge     .sum_init
    mov     edx, dword [rdi + rcx*4]
    inc     dword [r8 + rdx*4]
    mov     r10d, dword [r8 + rdx*4]
    cmp     r10d, r9d
    jle     .count_next
    mov     r9d, r10d
.count_next:
    inc     ecx
    jmp     .count_loop

.sum_init:
    xor     eax, eax                ; total
    xor     ecx, ecx
.sum_loop:
    cmp     ecx, 101
    jge     .done
    mov     edx, dword [r8 + rcx*4]
    cmp     edx, r9d
    jne     .sum_next
    add     eax, edx
.sum_next:
    inc     ecx
    jmp     .sum_loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
