# LeetCode 1442. Count Triplets That Can Form Two Arrays of Equal XOR
# int countTriplets(int *arr, int arrSize)
# 固定 i，枚举 k 并累计前缀异或；区间异或为 0 时贡献 k - i 个切分点。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize

    .text
    .globl  countTriplets
    .type   countTriplets, @function
countTriplets:
    xorl    %eax, %eax              # 答案
    xorl    %ecx, %ecx              # i
.Lct_outer:
    cmpl    %esi, %ecx
    jge     .Lct_done
    xorl    %r8d, %r8d              # xor(i..k)
    movl    %ecx, %r9d              # k = i
.Lct_inner:
    cmpl    %esi, %r9d
    jge     .Lct_next_i
    xorl    (%rdi,%r9,4), %r8d
    jnz     .Lct_continue
    movl    %r9d, %r10d
    subl    %ecx, %r10d             # k - i
    addl    %r10d, %eax
.Lct_continue:
    incl    %r9d
    jmp     .Lct_inner
.Lct_next_i:
    incl    %ecx
    jmp     .Lct_outer

.Lct_done:
    ret
    .size   countTriplets, .-countTriplets

    .section .note.GNU-stack,"",@progbits