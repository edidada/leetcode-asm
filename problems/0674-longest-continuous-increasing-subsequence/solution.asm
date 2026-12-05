; LeetCode 674. Longest Continuous Increasing Subsequence
; int findLengthOfLCIS(int *nums, int numsSize)
; 一次扫描，维护当前连续递增长度和最大长度。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global findLengthOfLCIS
findLengthOfLCIS:
    test    esi, esi
    jle     .zero
    mov     eax, 1                  ; best
    mov     edx, 1                  ; current
    mov     ecx, 1

.loop:
    cmp     ecx, esi
    jge     .done
    mov     r8d, dword [rdi + rcx*4]
    cmp     r8d, dword [rdi + rcx*4 - 4]
    jle     .reset
    inc     edx
    jmp     .update

.reset:
    mov     edx, 1

.update:
    cmp     edx, eax
    cmovg   eax, edx
    inc     ecx
    jmp     .loop

.done:
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
