# LeetCode 2341. Maximum Number of Pairs in Array
# int *numberOfPairs(int *nums, int numsSize, int *returnSize)
# 统计每个值出现次数，出现次数 / 2 累加为对数，余数累加为剩余数。
# 结果写入静态数组，返回 [pairs, left]，returnSize = 2。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  numberOfPairs
    .type   numberOfPairs, @function
numberOfPairs:
    leaq    pairs_counts(%rip), %r8
    xorl    %ecx, %ecx

.Lnp_zero:
    cmpl    $101, %ecx
    jge     .Lnp_count
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lnp_zero

.Lnp_count:
    xorl    %ecx, %ecx
.Lnp_count_loop:
    cmpl    %esi, %ecx
    jge     .Lnp_tally
    movl    (%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lnp_count_loop

.Lnp_tally:
    xorl    %r9d, %r9d              # pairs
    xorl    %r10d, %r10d            # leftover
    xorl    %ecx, %ecx
.Lnp_tally_loop:
    cmpl    $101, %ecx
    jge     .Lnp_done
    movl    (%r8,%rcx,4), %eax
    movl    %eax, %r11d
    shrl    $1, %r11d
    addl    %r11d, %r9d
    andl    $1, %eax
    addl    %eax, %r10d
    incl    %ecx
    jmp     .Lnp_tally_loop

.Lnp_done:
    leaq    pairs_result(%rip), %r8
    movl    %r9d, (%r8)
    movl    %r10d, 4(%r8)
    movl    $2, (%rdx)
    movq    %r8, %rax
    ret
    .size   numberOfPairs, .-numberOfPairs

    .bss
    .align  4
pairs_counts:
    .zero   404
pairs_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits