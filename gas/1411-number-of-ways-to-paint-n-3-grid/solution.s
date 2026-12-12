# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1411. Number of Ways to Paint N x 3 Grid
    # int numOfWays(int n)
    #
    # 每行只有两类有效涂法：ABA（两端同色）与 ABC（三色互异）。
    # a' = 3a + 2b，b' = 2a + 2b，初值 a = b = 6，答案 (a + b) mod 1e9+7。
    .text
    .globl numOfWays
numOfWays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq $1000000007, %r14
    movq $6, %rax  # a（ABA）
    movq $6, %rbx  # b（ABC）
    movl $1, %r13d
.LnumOfWaysl:
    cmpl %edi, %r13d
    jge .LnumOfWaysfin
    movq %rax, %r12  # a_old
    leaq (%rbx,%rbx,1), %r10  # 2b
    # nb = 2a + 2b
    leaq (%r12,%r12,1), %r11
    addq %r10, %r11
    movq %r11, %rax
    xorl %edx, %edx
    divq %r14
    movq %rdx, %rbx
    # na = 3a + 2b
    leaq (%r12,%r12,2), %r9
    addq %r10, %r9
    movq %r9, %rax
    xorl %edx, %edx
    divq %r14
    movq %rdx, %rax
    incl %r13d
    jmp .LnumOfWaysl
.LnumOfWaysfin:
    addq %rbx, %rax
    xorl %edx, %edx
    divq %r14
    movq %rdx, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

