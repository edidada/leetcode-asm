# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1366. Rank Teams by Votes
    # char* rankTeams(char** votes, int votesSize)
    #
    # 每个队按每个名次的票数组成向量，字典序比较，完全相同则字母小的在前。
    .bss
    .balign 16
cnt66:
    .zero 676 * 4
used66:
    .zero 32 * 1
out66:
    .zero 32 * 1
    .text
    .globl rankTeams
rankTeams:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq (%rbx), %rax
    xorl %r13d, %r13d
.LrankTeamssl:
    cmpb $0, (%rax,%r13,1)
    je .LrankTeamssld
    incl %r13d
    jmp .LrankTeamssl
.LrankTeamssld:
    # r13d = 队伍数（也是每个 vote 的长度）
    leaq cnt66(%rip), %rdi
    movl $676, %ecx
    xorl %eax, %eax
    rep stosl
    leaq used66(%rip), %rdi
    movl $32, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r14d, %r14d  # vote 下标
.LrankTeamsvl:
    cmpl %r12d, %r14d
    jge .LrankTeamsvld
    movq (%rbx,%r14,8), %rax
    xorl %r15d, %r15d  # 名次
.LrankTeamsch:
    cmpl %r13d, %r15d
    jge .LrankTeamschd
    movzbl (%rax,%r15,1), %ecx
    subl $65, %ecx
    imull $26, %ecx, %ecx
    addl %r15d, %ecx
    leaq cnt66(%rip), %rsi
    incl (%rsi,%rcx,4)
    incl %r15d
    jmp .LrankTeamsch
.LrankTeamschd:
    incl %r14d
    jmp .LrankTeamsvl
.LrankTeamsvld:
    # 选择排序
    leaq out66(%rip), %r15
    xorl %r14d, %r14d  # 已排好的个数
.LrankTeamssl2:
    cmpl %r13d, %r14d
    jge .LrankTeamssl2d
    movl $-1, %r8d  # 最佳队伍
    xorl %r9d, %r9d
.LrankTeamscan:
    cmpl $26, %r9d
    jge .LrankTeamscand
    leaq used66(%rip), %rsi
    cmpb $0, (%rsi,%r9,1)
    jne .LrankTeamscann
    cmpl $-1, %r8d
    je .LrankTeamstake
    # 比较 r9 与 r8
    xorl %ecx, %ecx
.LrankTeamscmp:
    cmpl %r13d, %ecx
    jge .LrankTeamstie
    movl %r9d, %eax
    imull $26, %eax, %eax
    addl %ecx, %eax
    leaq cnt66(%rip), %rsi
    movl (%rsi,%rax,4), %edx
    movl %r8d, %eax
    imull $26, %eax, %eax
    addl %ecx, %eax
    cmpl (%rsi,%rax,4), %edx
    jg .LrankTeamstake
    jl .LrankTeamscann
    incl %ecx
    jmp .LrankTeamscmp
.LrankTeamstie:
    cmpl %r8d, %r9d
    jl .LrankTeamstake
    jmp .LrankTeamscann
.LrankTeamstake:
    movl %r9d, %r8d
.LrankTeamscann:
    incl %r9d
    jmp .LrankTeamscan
.LrankTeamscand:
    leaq used66(%rip), %rsi
    movslq %r8d, %rax
    movb $1, (%rsi,%rax,1)
    leal 65(%r8), %ecx
    movb %cl, (%r15,%r14,1)
    incl %r14d
    jmp .LrankTeamssl2
.LrankTeamssl2d:
    movslq %r13d, %rax
    movb $0, (%r15,%rax,1)
    movq %r15, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

