# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2177. Find Three Consecutive Integers That Sum to a Given Number
    # long long *sumOfThree(long long num, int *returnSize)
    # 三个连续整数之和是中间数的 3 倍，所以 num % 3 == 0 时解为 [q-1, q, q+1]，否则为空。
    #
    # System V AMD64 ABI: rdi = num, rsi = returnSize
    .bss
    .balign 8
s3_out:
    .zero 3 * 8
    .text
    .globl sumOfThree
sumOfThree:
    movq %rdi, %rax
    cqo 
    movq $3, %rcx
    idivq %rcx  # rax = 商, rdx = 余数
    testq %rdx, %rdx
    jnz .LsumOfThreeempty
    leaq s3_out(%rip), %rcx
    leaq -1(%rax), %rdx
    movq %rdx, (%rcx)
    movq %rax, 8(%rcx)
    leaq 1(%rax), %rdx
    movq %rdx, 16(%rcx)
    movl $3, (%rsi)
    movq %rcx, %rax
    ret
.LsumOfThreeempty:
    movl $0, (%rsi)
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

