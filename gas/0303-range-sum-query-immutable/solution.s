# LeetCode 303. Range Sum Query - Immutable
# void buildPrefix(int *nums, int n, int *pref)
# int  sumRange(int *pref, int left, int right)
# GAS (AT&T syntax) / System V AMD64 ABI
# buildPrefix(rdi = nums, esi = n, rdx = pref)；sumRange(rdi = pref, esi = left, edx = right)
# 前缀和：sum(left..right) = pref[right+1] - pref[left]

    .text
    .globl  buildPrefix
    .type   buildPrefix, @function
buildPrefix:
    movl    $0, (%rdx)
    xorl    %ecx, %ecx
.Lbp_loop:
    cmpl    %esi, %ecx
    jge     .Lbp_done
    movl    (%rdx,%rcx,4), %eax
    addl    (%rdi,%rcx,4), %eax
    movl    %eax, 4(%rdx,%rcx,4)
    incl    %ecx
    jmp     .Lbp_loop
.Lbp_done:
    ret
    .size   buildPrefix, .-buildPrefix

    .globl  sumRange
    .type   sumRange, @function
sumRange:
    movslq  %esi, %rsi              # left
    movslq  %edx, %rdx              # right
    movl    4(%rdi,%rdx,4), %eax
    subl    (%rdi,%rsi,4), %eax
    ret
    .size   sumRange, .-sumRange

    .section .note.GNU-stack,"",@progbits