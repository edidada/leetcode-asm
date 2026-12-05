; LeetCode 3432. Count Partitions with Even Sum Difference
; int countPartitions(int *nums, int numsSize)
; 任意切分的左右和之差等于 total - 2 * 左半和，奇偶性与 total 相同。
; 因此总和为偶数时有 numsSize - 1 个合法切分，否则为 0。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

default rel

section .text
global countPartitions
countPartitions:
    xor     eax, eax                ; total
    xor     ecx, ecx                ; i

.loop:
    cmp     ecx, esi
    jge     .check
    add     eax, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop

.check:
    test    eax, 1
    jnz     .zero
    lea     eax, [rsi - 1]
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
