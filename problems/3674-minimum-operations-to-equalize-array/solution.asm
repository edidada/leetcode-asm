; LeetCode 3674. Minimum Operations to Equalize Array
; int minOperationsEqualize(int *nums, int numsSize)
; 统计每个值的出现次数，取最大频率。若最大频率超过一半，则需要
; numsSize - maxFrequency 次操作，否则无法通过最少操作完成（返回 0）。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
align 4
equalize_counts:
    resd 100001

section .text
global minOperationsEqualize
minOperationsEqualize:
    lea     r8, [rel equalize_counts]
    mov     r9, rdi                 ; nums
    mov     rdi, r8
    xor     eax, eax
    mov     ecx, 100001
    rep     stosd

    xor     ecx, ecx
.count:
    cmp     ecx, esi
    jge     .mode
    mov     eax, dword [r9 + rcx*4]
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .count

.mode:
    xor     ecx, ecx
    xor     r10d, r10d              ; max frequency
.mode_loop:
    cmp     ecx, 100001
    jge     .decide
    mov     eax, dword [r8 + rcx*4]
    cmp     eax, r10d
    jle     .mode_next
    mov     r10d, eax
.mode_next:
    inc     ecx
    jmp     .mode_loop

.decide:
    mov     eax, r10d
    add     eax, eax
    cmp     eax, esi
    jle     .zero
    mov     eax, esi
    sub     eax, r10d
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
