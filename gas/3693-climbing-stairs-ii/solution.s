# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3693. Climbing Stairs II
    # int climbStairs(int n, int *costs, int costsSize)
    # dp[j] = costs[j] + min_{d=1..3} (dp[j-d] + d*d)，dp[0] = 0。
    #
    # System V AMD64 ABI: rdi = n, rsi = costs, edx = costsSize
    .bss
    .balign 8
dp:
    .zero 100005 * 8
    .text
    .globl climbStairs
climbStairs:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %r12d  # n
    movq %rsi, %r13  # costs
    leaq dp(%rip), %rbx
    movq $0, (%rbx)
    movl $1, %ecx
.LclimbStairsouter:
    cmpl %r12d, %ecx
    jg .LclimbStairsdone
    movq $9223372036854775807, %r8  # best
    movl $1, %edx  # d
.LclimbStairsinner:
    cmpl $3, %edx
    jg .LclimbStairsstore
    movl %ecx, %eax
    subl %edx, %eax
    js .LclimbStairsnext_d
    movslq %eax, %rax
    movq (%rbx,%rax,8), %r9
    movl %edx, %eax
    imull %eax, %eax
    movslq %eax, %rax
    addq %rax, %r9
    cmpq %r8, %r9
    jge .LclimbStairsnext_d
    movq %r9, %r8
.LclimbStairsnext_d:
    incl %edx
    jmp .LclimbStairsinner
.LclimbStairsstore:
    movslq %ecx, %rax
    movslq -4(%r13,%rax,4), %r10
    addq %r10, %r8
    movq %r8, (%rbx,%rax,8)
    incl %ecx
    jmp .LclimbStairsouter
.LclimbStairsdone:
    movslq %r12d, %rax
    movq (%rbx,%rax,8), %rax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

