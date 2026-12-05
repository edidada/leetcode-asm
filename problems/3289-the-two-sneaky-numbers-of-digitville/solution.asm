; LeetCode 3289. The Two Sneaky Numbers of Digitville
; int *getSneakyNumbers(int *nums, int numsSize, int *returnSize)
; 统计每个数字出现的次数，出现两次的两个数字就是答案。
; 结果写入静态数组。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

default rel

section .bss
sneaky_counts:
    resd 100
sneaky_result:
    resd 2

section .text
global getSneakyNumbers
getSneakyNumbers:
    lea     r8, [rel sneaky_counts]
    lea     r9, [rel sneaky_result]

    xor     ecx, ecx
.zero:
    cmp     ecx, esi
    jge     .count_init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.count_init:
    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .collect_init
    mov     eax, dword [rdi + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.collect_init:
    xor     eax, eax                    ; result count
    xor     ecx, ecx
.collect:
    cmp     ecx, esi
    jge     .done
    cmp     dword [r8 + rcx*4], 2
    jne     .next
    mov     dword [r9 + rax*4], ecx
    inc     eax
.next:
    inc     ecx
    jmp     .collect

.done:
    mov     dword [rdx], eax
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
