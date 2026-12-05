; LeetCode 485. Max Consecutive Ones
; int findMaxConsecutiveOnes(int *nums, int numsSize)
; 扫描数组，维护当前连续 1 的长度和最大值。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findMaxConsecutiveOnes
findMaxConsecutiveOnes:
    xor     eax, eax                ; best
    xor     edx, edx                ; current
    xor     ecx, ecx                ; index

.loop:
    cmp     ecx, esi
    jge     .done
    cmp     dword [rdi + rcx*4], 0
    je      .reset
    inc     edx
    cmp     edx, eax
    cmovg   eax, edx
    jmp     .next

.reset:
    xor     edx, edx

.next:
    inc     ecx
    jmp     .loop

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
