# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1222. Queens That Can Attack the King
    # int** queensAttacktheKing(int** queens, int queensSize, int* queensColSize, int* king,
    #                           int kingSize, int* returnSize, int** returnColumnSizes)
    #
    # 8x8 棋盘标记皇后，从国王位置沿 8 个方向逐格扫描，遇到的第一个皇后即为答案。
    .bss
    .balign 8
qk_board:
    .zero 72 * 1
qk_buf:
    .zero 40 * 4
    .data
qk_dr:
    .byte -1,-1,-1,0,0,1,1,1
qk_dc:
    .byte -1,0,1,-1,1,-1,0,1
    .text
    .globl queensAttacktheKing
queensAttacktheKing:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx  # queens
    movl %esi, %r12d  # queensSize
    movq %rdx, (%rsp)  # queensColSize（未用）
    movq %rcx, 8(%rsp)  # king
    movq %r9, 16(%rsp)  # returnSize
    movq 96(%rsp), %rax  # 第 7 个参数 returnColumnSizes
    movq %rax, 24(%rsp)
    # 清空棋盘
    leaq qk_board(%rip), %rdi
    movl $72, %ecx
    xorl %eax, %eax
    rep stosb
    # 标记皇后
    xorl %ebp, %ebp
.LqueensAttacktheKingq1:
    cmpl %r12d, %ebp
    jge .LqueensAttacktheKingq1d
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rax
    movl (%rax), %ecx
    movl 4(%rax), %edx
    shll $3, %ecx
    addl %edx, %ecx
    movslq %ecx, %rcx
    leaq qk_board(%rip), %rdi
    movb $1, (%rdi,%rcx,1)
    incl %ebp
    jmp .LqueensAttacktheKingq1
.LqueensAttacktheKingq1d:
    movq 8(%rsp), %rax
    movl (%rax), %r12d  # 王行
    movl 4(%rax), %r13d  # 王列
    xorl %r14d, %r14d  # 答案个数
    xorl %r15d, %r15d  # 方向序号
.LqueensAttacktheKingdir:
    cmpl $8, %r15d
    jge .LqueensAttacktheKingdird
    leaq qk_dr(%rip), %rax
    movslq %r15d, %rcx
    movsbq (%rax,%rcx,1), %r8
    leaq qk_dc(%rip), %rax
    movsbq (%rax,%rcx,1), %r9
    movl %r12d, %ebx
    movl %r13d, %ebp
.LqueensAttacktheKingstep:
    addl %r8d, %ebx
    addl %r9d, %ebp
    cmpl $0, %ebx
    jl .LqueensAttacktheKingnextdir
    cmpl $8, %ebx
    jge .LqueensAttacktheKingnextdir
    cmpl $0, %ebp
    jl .LqueensAttacktheKingnextdir
    cmpl $8, %ebp
    jge .LqueensAttacktheKingnextdir
    movl %ebx, %eax
    shll $3, %eax
    addl %ebp, %eax
    cdqe 
    leaq qk_board(%rip), %rdi
    cmpb $0, (%rdi,%rax,1)
    je .LqueensAttacktheKingstep
    leaq qk_buf(%rip), %rdi
    movl %r14d, %edx
    shll $3, %edx
    movslq %edx, %rdx
    addq %rdx, %rdi
    movl %ebx, (%rdi)
    movl %ebp, 4(%rdi)
    incl %r14d
.LqueensAttacktheKingnextdir:
    incl %r15d
    jmp .LqueensAttacktheKingdir
.LqueensAttacktheKingdird:
    movl %r14d, %edi
    shll $3, %edi
    call malloc@PLT
    movq %rax, %r12
    movl %r14d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %r13
    xorl %ecx, %ecx
.LqueensAttacktheKingo1:
    cmpl %r14d, %ecx
    jge .LqueensAttacktheKingo1d
    movl %ecx, %eax
    shll $3, %eax
    cdqe 
    leaq qk_buf(%rip), %rdi
    addq %rax, %rdi
    movslq %ecx, %rdx
    movq %rdi, (%r12,%rdx,8)
    movl $2, (%r13,%rdx,4)
    incl %ecx
    jmp .LqueensAttacktheKingo1
.LqueensAttacktheKingo1d:
    movq 16(%rsp), %rcx
    movl %r14d, (%rcx)
    movq 24(%rsp), %rcx
    movq %r13, (%rcx)
    movq %r12, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

