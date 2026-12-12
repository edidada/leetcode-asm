# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3712. Sum of Elements With Frequency Divisible by K
    # int sumDivisibleByK(int *nums, int numsSize, int k)
    # 用计数数组统计每个值的出现次数，再把满足 count % k == 0 的值乘以次数累加。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax
    .bss
    .balign 4
frequency_divisible_counts:
    .zero 101 * 4
    .text
    .globl sumDivisibleByK
sumDivisibleByK:
    movl %edx, %r10d  # k
    leaq frequency_divisible_counts(%rip), %r8
    xorl %ecx, %ecx
.LsumDivisibleByKzero:
    cmpl $101, %ecx
    jge .LsumDivisibleByKcount
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LsumDivisibleByKzero
.LsumDivisibleByKcount:
    xorl %ecx, %ecx
.LsumDivisibleByKcount_loop:
    cmpl %esi, %ecx
    jge .LsumDivisibleByKsum
    movl (%rdi,%rcx,4), %eax
    incl (%r8,%rax,4)
    incl %ecx
    jmp .LsumDivisibleByKcount_loop
.LsumDivisibleByKsum:
    xorl %r9d, %r9d  # answer
    movl $1, %ecx  # value = 1..100
.LsumDivisibleByKsum_loop:
    cmpl $101, %ecx
    jge .LsumDivisibleByKdone
    movl (%r8,%rcx,4), %edx  # count
    testl %edx, %edx
    jz .LsumDivisibleByKnext
    movl %edx, %eax
    xorl %edx, %edx
    divl %r10d  # edx = count % k
    testl %edx, %edx
    jnz .LsumDivisibleByKnext
    movl (%r8,%rcx,4), %eax  # 恢复 count
    imull %ecx, %eax  # count * value
    addl %eax, %r9d
.LsumDivisibleByKnext:
    incl %ecx
    jmp .LsumDivisibleByKsum_loop
.LsumDivisibleByKdone:
    movl %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

