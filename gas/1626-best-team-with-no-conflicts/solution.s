# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1626. Best Team With No Conflicts
    # int bestTeamScore(int* scores, int scoresSize, int* ages, int agesSize)
    #
    # 按 (年龄, 分数) 升序排序后，对分数做最长不降子序列加权和 DP。
    .bss
sc26:
    .zero 1005 * 4
ag26:
    .zero 1005 * 4
dp26:
    .zero 1005 * 4
ord26:
    .zero 1005 * 4
    .text
    .globl bestTeamScore
bestTeamScore:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # scores
    movl %esi, %r12d  # n
    movq %rdx, %r13  # ages
    # 简单插入排序（n <= 1000）
    leaq sc26(%rip), %r14
    leaq ag26(%rip), %r15
    xorl %ecx, %ecx
.LbestTeamScorecp:
    cmpl %r12d, %ecx
    jge .LbestTeamScorecpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movslq %ecx, %rdx
    movl %eax, (%r14,%rdx,4)
    movslq %ecx, %rax
    movl (%r13,%rax,4), %eax
    movl %eax, (%r15,%rdx,4)
    incl %ecx
    jmp .LbestTeamScorecp
.LbestTeamScorecpd:
    movl $1, %ecx
.LbestTeamScoreins:
    cmpl %r12d, %ecx
    jge .LbestTeamScoreinsd
    movslq %ecx, %rax
    movl (%r14,%rax,4), %r8d  # key score
    movl (%r15,%rax,4), %r9d  # key age
    movl %ecx, %r10d
    decl %r10d
.LbestTeamScoresh:
    testl %r10d, %r10d
    js .LbestTeamScoreshd
    movslq %r10d, %rdx
    movl (%r15,%rdx,4), %eax  # age
    cmpl %r9d, %eax
    jg .LbestTeamScoremove
    jl .LbestTeamScoreshd
    movl (%r14,%rdx,4), %eax  # score
    cmpl %r8d, %eax
    jle .LbestTeamScoreshd
.LbestTeamScoremove:
    movslq %r10d, %rdx
    movl (%r14,%rdx,4), %eax
    movl %r10d, %r11d
    incl %r11d
    movslq %r11d, %r11
    movl %eax, (%r14,%r11,4)
    movl (%r15,%rdx,4), %eax
    movl %eax, (%r15,%r11,4)
    decl %r10d
    jmp .LbestTeamScoresh
.LbestTeamScoreshd:
    movl %r10d, %r11d
    incl %r11d
    movslq %r11d, %r11
    movl %r8d, (%r14,%r11,4)
    movl %r9d, (%r15,%r11,4)
    incl %ecx
    jmp .LbestTeamScoreins
.LbestTeamScoreinsd:
    # DP
    xorl %r8d, %r8d  # 答案
    xorl %ecx, %ecx
.LbestTeamScorei:
    cmpl %r12d, %ecx
    jge .LbestTeamScoreid
    movslq %ecx, %rax
    movl (%r14,%rax,4), %r9d  # 当前分数
    xorl %r10d, %r10d  # 最优前置和
    xorl %edx, %edx
.LbestTeamScorej:
    cmpl %ecx, %edx
    jge .LbestTeamScorejd
    movslq %edx, %rax
    movl (%r14,%rax,4), %eax
    cmpl %r9d, %eax
    jg .LbestTeamScorejn
    leaq dp26(%rip), %rax
    movslq %edx, %r11
    movl (%rax,%r11,4), %eax
    cmpl %r10d, %eax
    jle .LbestTeamScorejn
    movl %eax, %r10d
.LbestTeamScorejn:
    incl %edx
    jmp .LbestTeamScorej
.LbestTeamScorejd:
    addl %r9d, %r10d
    leaq dp26(%rip), %rax
    movslq %ecx, %r11
    movl %r10d, (%rax,%r11,4)
    cmpl %r8d, %r10d
    jle .LbestTeamScorenx
    movl %r10d, %r8d
.LbestTeamScorenx:
    incl %ecx
    jmp .LbestTeamScorei
.LbestTeamScoreid:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

