; LeetCode 3701. Compute Alternating Sum
; int alternatingSum(int *nums, int numsSize)
; 偶数下标取正，奇数下标取负，累加得到交替和。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global alternatingSum
alternatingSum:
    xor     eax, eax                ; sum = 0
    xor     ecx, ecx                ; i = 0

.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]
    test    ecx, 1
    jnz     .odd
    add     eax, edx
    jmp     .next

.odd:
    sub     eax, edx

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
