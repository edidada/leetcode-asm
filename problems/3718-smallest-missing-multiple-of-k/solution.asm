; LeetCode 3718. Smallest Missing Multiple of K
; int smallestMissingMultiple(int *nums, int numsSize, int k)
; 从 k 开始逐个枚举 k 的倍数，第一个不在数组中的倍数就是答案。
;
; System V AMD64 ABI

default rel

section .text
global smallestMissingMultiple
smallestMissingMultiple:
    mov     r8d, edx
.loop:
    xor     r9d, r9d
.chk:
    cmp     r9d, esi
    jge     .found
    cmp     dword [rdi + r9 * 4], r8d
    je      .next
    inc     r9d
    jmp     .chk
.found:
    mov     eax, r8d
    ret
.next:
    add     r8d, edx
    jmp     .loop

section .note.GNU-stack noalloc noexec nowrite progbits
