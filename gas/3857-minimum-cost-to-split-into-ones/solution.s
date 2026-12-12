# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3857. Minimum Cost to Split into Ones
    # int minCost(int n)
    # 最优策略每次只剥下一个 1，代价依次为 (n-1)+(n-2)+...+1 = n*(n-1)/2。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl minCost
minCost:
    movl %edi, %eax
    movl %eax, %edx
    decl %edx
    imull %edx, %eax
    shrl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

