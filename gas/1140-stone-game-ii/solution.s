# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1140. Stone Game II
    # int stoneGameII(int* piles, int pilesSize)
    #
    # 后缀和 suf[i]；dp[i][m] 表示「从第 i 堆开始、当前 M = m」时先手能拿到的最大石子数。
    # 转移：dp[i][m] = max_{x=1..2m, i+x<=n} (suf[i] - dp[i+x][min(m,x)])
    # 从后往前填表，答案是 dp[0][1]。
    .bss
    .balign 4
sg2_suf:
    .zero 105 * 4
sg2_dp:
    .zero 11025 * 4
    .text
    .globl stoneGameII
stoneGameII:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq sg2_suf(%rip), %r13
    leaq sg2_dp(%rip), %r14
    movslq %r12d, %rax
    movl $0, (%r13,%rax,4)
    movl %r12d, %ebp
    decl %ebp
.LstoneGameIIsum:
    testl %ebp, %ebp
    js .LstoneGameIIsumd
    movslq %ebp, %rax
    movl (%rbx,%rax,4), %ecx
    movslq %ebp, %rdx
    movl 4(%r13,%rdx,4), %eax
    addl %ecx, %eax
    movl %eax, (%r13,%rdx,4)
    decl %ebp
    jmp .LstoneGameIIsum
.LstoneGameIIsumd:
    movl %r12d, %r15d
    incl %r15d  # w = n + 1
    movl %r15d, %eax
    imull %r15d, %eax
    movl %eax, %ecx
    xorl %eax, %eax
    movq %r14, %rdi
    rep stosl
    movl %r12d, %ebp
    decl %ebp
.LstoneGameIIi:
    testl %ebp, %ebp
    js .LstoneGameIIid
    movslq %ebp, %rax
    movl (%r13,%rax,4), %r11d  # suf[i]
    movl %r12d, %ecx
.LstoneGameIIm:
    testl %ecx, %ecx
    jle .LstoneGameIImd
    xorl %r9d, %r9d  # best
    movl $1, %r8d
.LstoneGameIIx:
    leal (%rcx,%rcx,1), %eax
    cmpl %eax, %r8d
    jg .LstoneGameIIxd
    movl %ebp, %eax
    addl %r8d, %eax
    cmpl %r12d, %eax
    jg .LstoneGameIIxd
    movl %ecx, %edx
    cmpl %edx, %r8d
    jl .LstoneGameIImm
    movl %r8d, %edx
.LstoneGameIImm:
    imull %r15d, %eax
    addl %edx, %eax
    cdqe 
    movl (%r14,%rax,4), %r10d
    movl %r11d, %eax
    subl %r10d, %eax
    cmpl %r9d, %eax
    jle .LstoneGameIIxn
    movl %eax, %r9d
.LstoneGameIIxn:
    incl %r8d
    jmp .LstoneGameIIx
.LstoneGameIIxd:
    movl %ebp, %eax
    imull %r15d, %eax
    addl %ecx, %eax
    cdqe 
    movl %r9d, (%r14,%rax,4)
    decl %ecx
    jmp .LstoneGameIIm
.LstoneGameIImd:
    decl %ebp
    jmp .LstoneGameIIi
.LstoneGameIIid:
    movl 4(%r14), %eax  # dp[0][1]
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

