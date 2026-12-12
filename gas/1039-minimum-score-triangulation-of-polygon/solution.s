# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1039. Minimum Score Triangulation of Polygon
    # int minScoreTriangulation(int* values, int valuesSize)
    #
    # 区间 DP：dp[i][j] 表示多边形顶点 i..j 三角剖分的最小得分。
    # dp[i][j] = min over k in (i,j) { dp[i][k] + dp[k][j] + v[i]*v[k]*v[j] }
    .bss
    .balign 4
tri_dp:
    .zero 2601 * 4
    .text
    .globl minScoreTriangulation
minScoreTriangulation:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    cmpl $3, %r12d
    jge .LminScoreTriangulationgo
    xorl %eax, %eax
    jmp .LminScoreTriangulationout
.LminScoreTriangulationgo:
    leaq tri_dp(%rip), %rdi
    xorl %eax, %eax
    movl $2601, %ecx
    rep stosl
    movl $2, %r13d
.LminScoreTriangulationlen:
    cmpl %r12d, %r13d
    jge .LminScoreTriangulationlend
    xorl %r14d, %r14d
.LminScoreTriangulationi:
    movl %r12d, %eax
    decl %eax
    subl %r13d, %eax
    cmpl %eax, %r14d
    jg .LminScoreTriangulationid
    movl %r14d, %eax
    addl %r13d, %eax
    movl %eax, (%rsp)
    movl $2000000000, %r15d
    movl %r14d, %ecx
    incl %ecx
.LminScoreTriangulationk:
    cmpl (%rsp), %ecx
    jge .LminScoreTriangulationkd
    movl %r14d, %eax
    imull $51, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    leaq tri_dp(%rip), %r9
    movl (%r9,%rax,4), %r10d
    movl %ecx, %eax
    imull $51, %eax
    addl (%rsp), %eax
    movslq %eax, %rax
    movl (%r9,%rax,4), %r11d
    addl %r11d, %r10d
    movslq %r14d, %rax
    movslq %ecx, %rdx
    movl (%rbx,%rax,4), %r8d
    movl (%rbx,%rdx,4), %r11d
    imull %r11d, %r8d
    movl (%rsp), %edx
    movslq %edx, %rdx
    movl (%rbx,%rdx,4), %r11d
    imull %r11d, %r8d
    addl %r8d, %r10d
    cmpl %r15d, %r10d
    jge .LminScoreTriangulationkn
    movl %r10d, %r15d
.LminScoreTriangulationkn:
    incl %ecx
    jmp .LminScoreTriangulationk
.LminScoreTriangulationkd:
    movl %r14d, %eax
    imull $51, %eax
    addl (%rsp), %eax
    movslq %eax, %rax
    leaq tri_dp(%rip), %r9
    movl %r15d, (%r9,%rax,4)
    incl %r14d
    jmp .LminScoreTriangulationi
.LminScoreTriangulationid:
    incl %r13d
    jmp .LminScoreTriangulationlen
.LminScoreTriangulationlend:
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    leaq tri_dp(%rip), %r9
    movl (%r9,%rax,4), %eax
.LminScoreTriangulationout:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

