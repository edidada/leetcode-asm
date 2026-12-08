; LeetCode 3513. Number of Unique XOR Triplets I
; int uniqueXorTriplets(int *nums, int numsSize)
; nums 是 1..n 的排列，且下标可重复。
; n <= 2 时答案为 n；n >= 3 时所有异或值恰好填满 [0, 2^bitlen(n) - 1]。
;
; System V AMD64 ABI: rdi = nums, esi = numsSize

default rel

section .text
global uniqueXorTriplets
uniqueXorTriplets:
    cmp     esi, 2
    jg      .big
    mov     eax, esi
    ret
.big:
    bsr     ecx, esi                ; 最高位下标
    mov     eax, 2
    shl     eax, cl                 ; 2^(下标+1)
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
