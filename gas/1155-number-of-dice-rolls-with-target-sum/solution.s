# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1155. Number of Dice Rolls With Target Sum
    # int numRollsToTarget(int n, int k, int target)
    #
    # dp[s] 表示掷出当前骰子数后总和为 s 的方案数，转移
    # next[s] = sum_{v=1..k} dp[s-v]，最后取 dp[target]，全程对 1e9+7 取模。
    .bss
    .balign 4
ndr_cur:
    .zero 1005 * 4
ndr_nxt:
    .zero 1005 * 4
    .text
    .globl numRollsToTarget
numRollsToTarget:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d
    movl %esi, %r13d
    movl %edx, %r14d
    leaq ndr_cur(%rip), %rbx
    leaq ndr_nxt(%rip), %rbp
    movl $1005, %ecx
    xorl %eax, %eax
    movq %rbx, %rdi
    rep stosl
    movl $1, (%rbx)
    xorl %r15d, %r15d
.LnumRollsToTargetdice:
    cmpl %r12d, %r15d
    jge .LnumRollsToTargetdd
    movl $1005, %ecx
    xorl %eax, %eax
    movq %rbp, %rdi
    rep stosl
    xorl %r8d, %r8d
.LnumRollsToTargetsum:
    cmpl %r14d, %r8d
    jg .LnumRollsToTargetsumd
    movslq %r8d, %rax
    movq %rax, %r9
    xorl %r10d, %r10d
    movl $1, %ecx
.LnumRollsToTargetk:
    cmpl %r13d, %ecx
    jg .LnumRollsToTargetkd
    movl %r8d, %eax
    subl %ecx, %eax
    js .LnumRollsToTargetkn
    movslq %eax, %rax
    movl (%rbx,%rax,4), %eax
    addq %rax, %r10
.LnumRollsToTargetkn:
    incl %ecx
    jmp .LnumRollsToTargetk
.LnumRollsToTargetkd:
    movq %r10, %rax
    movq $1000000007, %rcx
    xorl %edx, %edx
    divq %rcx
    movslq %r8d, %rax
    movl %edx, (%rbp,%rax,4)
    incl %r8d
    jmp .LnumRollsToTargetsum
.LnumRollsToTargetsumd:
    xchgq %rbp, %rbx
    incl %r15d
    jmp .LnumRollsToTargetdice
.LnumRollsToTargetdd:
    movslq %r14d, %rax
    movl (%rbx,%rax,4), %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

