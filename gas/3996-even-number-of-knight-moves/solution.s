# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3996. Even Number of Knight Moves
    # bool canReach(int *start, int startSize, int *target, int targetSize)
    # 马每次移动改变 (x + y) 的奇偶性，所以偶数步可达 <=> 两点的 (x + y) 奇偶性相同。
    #
    # System V AMD64 ABI: rdi = start, esi = startSize, rdx = target, ecx = targetSize
    .text
    .globl canReach
canReach:
    movl (%rdi), %eax
    addl 4(%rdi), %eax
    andl $1, %eax
    movl (%rdx), %r8d
    addl 4(%rdx), %r8d
    andl $1, %r8d
    cmpl %r8d, %eax
    jne .LcanReachno
    movl $1, %eax
    ret
.LcanReachno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

