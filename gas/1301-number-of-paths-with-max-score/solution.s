# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1301. Number of Paths with Max Score
    # int* pathsWithMaxScore(char** board, int boardSize, int* returnSize)
    #
    # 从右下角 S 往左上 E 做 DP：
    # score[i][j] = 到 (0,0) 的最大得分，ways[i][j] = 取到该得分的方案数。
    # 来源只有 (i+1,j)、(i,j+1)、(i+1,j+1) 三个。
    .equ MOD, 1000000007
    # 候选格下标在 eax，累加进 r9d(best) / r10d(ways)
    .bss
    .balign 16
sc01:
    .zero 10201 * 4
wy01:
    .zero 10201 * 4
out01:
    .zero 2 * 4
    .text
    .globl pathsWithMaxScore
pathsWithMaxScore:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # rows
    movq %rdx, 24(%rsp)  # returnSize
    movq (%rbx), %rax
    xorl %r13d, %r13d
.LpathsWithMaxScoresl:
    cmpb $0, (%rax,%r13,1)
    je .LpathsWithMaxScoresd
    incl %r13d
    jmp .LpathsWithMaxScoresl
.LpathsWithMaxScoresd:
    leaq sc01(%rip), %rdi
    movl $10201, %ecx
    movl $-1, %eax
    rep stosl
    leaq wy01(%rip), %rdi
    movl $10201, %ecx
    xorl %eax, %eax
    rep stosl
    leaq sc01(%rip), %r14
    leaq wy01(%rip), %r15
    movl %r12d, %eax
    decl %eax
    imull %r13d, %eax
    addl %r13d, %eax
    decl %eax  # (rows-1)*cols + (cols-1)
    movslq %eax, %rax
    movl $0, (%r14,%rax,4)
    movl $1, (%r15,%rax,4)
    movl %r12d, %ecx
    decl %ecx  # i
.LpathsWithMaxScoreli:
    testl %ecx, %ecx
    js .LpathsWithMaxScoredone
    movl %r13d, %r8d
    decl %r8d  # j
.LpathsWithMaxScorelj:
    testl %r8d, %r8d
    js .LpathsWithMaxScorelin
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ecx
    jne .LpathsWithMaxScorechk
    movl %r13d, %eax
    decl %eax
    cmpl %eax, %r8d
    je .LpathsWithMaxScoreljn
.LpathsWithMaxScorechk:
    movq (%rbx,%rcx,8), %rax
    movzbl (%rax,%r8,1), %edx
    cmpb $88, %dl
    je .LpathsWithMaxScoreljn
    movl %edx, 16(%rsp)
    movl %ecx, %r11d
    imull %r13d, %r11d
    addl %r8d, %r11d  # base
    movl %r11d, (%rsp)
    movl $-1, %r9d
    xorl %r10d, %r10d
    # 右 (i, j+1)
    leal 1(%r8d), %eax
    cmpl %r13d, %eax
    jge .LpathsWithMaxScorenr
    movl %r11d, %eax
    incl %eax
    movslq %eax, %rdx
    movl (%r14,%rdx,4), %r11d
    cmpl $-1, %r11d
    je .LpathsWithMaxScoremacro_CONSID_1skip
    cmpl %r9d, %r11d
    jl .LpathsWithMaxScoremacro_CONSID_1skip
    jg .LpathsWithMaxScoremacro_CONSID_1new
    movl (%r15,%rdx,4), %eax
    addl %eax, %r10d
    cmpl $1000000007, %r10d
    jl .LpathsWithMaxScoremacro_CONSID_1skip
    subl $1000000007, %r10d
    jmp .LpathsWithMaxScoremacro_CONSID_1skip
.LpathsWithMaxScoremacro_CONSID_1new:
    movl %r11d, %r9d
    movl (%r15,%rdx,4), %r10d
.LpathsWithMaxScoremacro_CONSID_1skip:
.LpathsWithMaxScorenr:
    # 下 (i+1, j)
    movl %ecx, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LpathsWithMaxScorend
    movl %r11d, %eax
    addl %r13d, %eax
    movslq %eax, %rdx
    movl (%r14,%rdx,4), %r11d
    cmpl $-1, %r11d
    je .LpathsWithMaxScoremacro_CONSID_2skip
    cmpl %r9d, %r11d
    jl .LpathsWithMaxScoremacro_CONSID_2skip
    jg .LpathsWithMaxScoremacro_CONSID_2new
    movl (%r15,%rdx,4), %eax
    addl %eax, %r10d
    cmpl $1000000007, %r10d
    jl .LpathsWithMaxScoremacro_CONSID_2skip
    subl $1000000007, %r10d
    jmp .LpathsWithMaxScoremacro_CONSID_2skip
.LpathsWithMaxScoremacro_CONSID_2new:
    movl %r11d, %r9d
    movl (%r15,%rdx,4), %r10d
.LpathsWithMaxScoremacro_CONSID_2skip:
    # 右下 (i+1, j+1)
    leal 1(%r8d), %eax
    cmpl %r13d, %eax
    jge .LpathsWithMaxScorend
    movl %r11d, %eax
    addl %r13d, %eax
    incl %eax
    movslq %eax, %rdx
    movl (%r14,%rdx,4), %r11d
    cmpl $-1, %r11d
    je .LpathsWithMaxScoremacro_CONSID_3skip
    cmpl %r9d, %r11d
    jl .LpathsWithMaxScoremacro_CONSID_3skip
    jg .LpathsWithMaxScoremacro_CONSID_3new
    movl (%r15,%rdx,4), %eax
    addl %eax, %r10d
    cmpl $1000000007, %r10d
    jl .LpathsWithMaxScoremacro_CONSID_3skip
    subl $1000000007, %r10d
    jmp .LpathsWithMaxScoremacro_CONSID_3skip
.LpathsWithMaxScoremacro_CONSID_3new:
    movl %r11d, %r9d
    movl (%r15,%rdx,4), %r10d
.LpathsWithMaxScoremacro_CONSID_3skip:
.LpathsWithMaxScorend:
    testl %r9d, %r9d
    js .LpathsWithMaxScoreljn
    movl 16(%rsp), %edx
    cmpb $49, %dl
    jb .LpathsWithMaxScorenod
    cmpb $57, %dl
    ja .LpathsWithMaxScorenod
    subl $48, %edx
    addl %edx, %r9d
.LpathsWithMaxScorenod:
    movl (%rsp), %r11d
    movslq %r11d, %r11
    movl %r9d, (%r14,%r11,4)
    movl %r10d, (%r15,%r11,4)
.LpathsWithMaxScoreljn:
    decl %r8d
    jmp .LpathsWithMaxScorelj
.LpathsWithMaxScorelin:
    decl %ecx
    jmp .LpathsWithMaxScoreli
.LpathsWithMaxScoredone:
    leaq out01(%rip), %rax
    movl $0, (%rax)
    movl $0, 4(%rax)
    movq 24(%rsp), %rcx
    movl $2, (%rcx)
    movl (%r14), %ecx
    testl %ecx, %ecx
    js .LpathsWithMaxScoreret
    movl %ecx, (%rax)
    movl (%r15), %ecx
    movl %ecx, 4(%rax)
.LpathsWithMaxScoreret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

