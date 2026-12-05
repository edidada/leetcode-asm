; LeetCode 1748. Sum of Unique Elements
; int sumOfUnique(int *nums, int numsSize)
; 元素范围 1..100，用计数数组统计出现次数，最后累加只出现一次的元素。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
unique_counts:
    resd 101

section .text
global sumOfUnique
sumOfUnique:
    lea     r8, [rel unique_counts]
    xor     ecx, ecx
    xor     eax, eax

.zero:
    cmp     ecx, 101
    jge     .count_setup
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_setup:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .sum_setup
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.sum_setup:
    xor     edx, edx                ; sum
    mov     ecx, 1
.sum:
    cmp     ecx, 101
    jge     .done
    cmp     dword [r8 + rcx*4], 1
    jne     .next
    add     edx, ecx
.next:
    inc     ecx
    jmp     .sum

.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
