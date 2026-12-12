# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3954. Sum of Compatible Numbers in Range I
    # int sumOfGoodIntegers(int n, int k)
    # 枚举 [n-k, n+k] 中的正整数，筛掉与 n 有公共置位的数，其余累加。
    #
    # System V AMD64 ABI: edi = n, esi = k
    .text
    .globl sumOfGoodIntegers
sumOfGoodIntegers:
    movl %edi, %r8d
    subl %esi, %r8d  # lo
    cmpl $1, %r8d
    jge .LsumOfGoodIntegersok
    movl $1, %r8d
.LsumOfGoodIntegersok:
    movl %edi, %r9d
    addl %esi, %r9d  # hi
    xorl %eax, %eax  # 和
.LsumOfGoodIntegersloop:
    cmpl %r9d, %r8d
    jg .LsumOfGoodIntegersdone
    movl %r8d, %edx
    andl %edi, %edx
    jnz .LsumOfGoodIntegersnext
    addl %r8d, %eax
.LsumOfGoodIntegersnext:
    incl %r8d
    jmp .LsumOfGoodIntegersloop
.LsumOfGoodIntegersdone:
    ret
    .section .note.GNU-stack,"",@progbits

