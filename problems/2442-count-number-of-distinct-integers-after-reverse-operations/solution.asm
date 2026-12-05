; LeetCode 2442. Count Number of Distinct Integers After Reverse Operations
; int countDistinctIntegers(int *nums, int numsSize)
; 用布尔集合记录原数组中的数和它们反转后的数，统计不同值的个数。
; 数值不超过 10^6，反转结果也不会超过 10^6。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .bss
distinct_integers_set:
    resb 1000001

section .text
global countDistinctIntegers
countDistinctIntegers:
    lea     r8, [rel distinct_integers_set]
    xor     ecx, ecx
.zero:
    cmp     ecx, 1000001
    jge     .process
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.process:
    xor     r9d, r9d                ; 不同值个数
    xor     ecx, ecx                ; 数组下标
    mov     r10d, 10
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]

    cmp     byte [r8 + rax], 0      ; 原数
    jne     .skip_original
    mov     byte [r8 + rax], 1
    inc     r9d
.skip_original:
    xor     r11d, r11d              ; 反转后的数
    test    eax, eax
    jz      .skip_reverse
.reverse:
    xor     edx, edx
    div     r10d
    imul    r11d, r11d, 10
    add     r11d, edx
    test    eax, eax
    jnz     .reverse

    cmp     byte [r8 + r11], 0
    jne     .skip_reverse
    mov     byte [r8 + r11], 1
    inc     r9d
.skip_reverse:
    inc     ecx
    jmp     .outer

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
