# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4097. Minimum Value of Merged Integers
    # int minMergedInteger(int *nums, int numsSize)
    # 拼接 = a * 10^len(b) + b，逐对计算取最小。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl minMergedInteger
minMergedInteger:
    movl $2147483647, %r9d  # 当前最小
    xorl %ecx, %ecx  # 对下标
.LminMergedIntegerpair:
    leal (,%rcx,2), %eax
    cmpl %esi, %eax
    jge .LminMergedIntegerdone
    movslq %eax, %rax
    movl (%rdi,%rax,4), %r10d  # a
    movl 4(%rdi,%rax,4), %r11d  # b
    # 10^len(b)：至少 10，随后按数量级递增
    movl $10, %edx
    cmpl $10, %r11d
    jl .LminMergedIntegercalc
    movl $100, %edx
    cmpl $100, %r11d
    jl .LminMergedIntegercalc
    movl $1000, %edx
    cmpl $1000, %r11d
    jl .LminMergedIntegercalc
    movl $10000, %edx
    cmpl $10000, %r11d
    jl .LminMergedIntegercalc
    movl $100000, %edx
    cmpl $100000, %r11d
    jl .LminMergedIntegercalc
    movl $1000000, %edx
    cmpl $1000000, %r11d
    jl .LminMergedIntegercalc
    movl $10000000, %edx
    cmpl $10000000, %r11d
    jl .LminMergedIntegercalc
    movl $100000000, %edx
    cmpl $100000000, %r11d
    jl .LminMergedIntegercalc
    movl $1000000000, %edx
.LminMergedIntegercalc:
    imull %edx, %r10d
    addl %r11d, %r10d
    cmpl %r9d, %r10d
    jge .LminMergedIntegernext
    movl %r10d, %r9d
.LminMergedIntegernext:
    incl %ecx
    jmp .LminMergedIntegerpair
.LminMergedIntegerdone:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

