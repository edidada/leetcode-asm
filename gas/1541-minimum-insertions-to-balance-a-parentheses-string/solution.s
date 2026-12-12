# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1541. Minimum Insertions to Balance a Parentheses String
    # int minInsertions(char* s)
    #
    # 每个 '(' 需要两个 ')'。扫描时统计未配对的 '(' 与已插入次数。
    .text
    .globl minInsertions
minInsertions:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx
    xorl %r12d, %r12d  # 未配对的 '('
    xorl %r13d, %r13d  # 需要插入的次数
    xorl %ecx, %ecx  # i
.LminInsertionsl:
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %eax
    testl %eax, %eax
    jz .LminInsertionsdn
    cmpl $40, %eax
    jne .LminInsertionsclose
    incl %r12d
    incl %ecx
    jmp .LminInsertionsl
.LminInsertionsclose:
    movslq %ecx, %rax
    cmpb $41, 1(%rbx,%rax,1)
    jne .LminInsertionssingle
    testl %r12d, %r12d
    jz .LminInsertionsneedopen
    decl %r12d
    addl $2, %ecx
    jmp .LminInsertionsl
.LminInsertionsneedopen:
    incl %r13d
    addl $2, %ecx
    jmp .LminInsertionsl
.LminInsertionssingle:
    # 单个 ')'：补一个 ')'，组成一对
    incl %r13d
    testl %r12d, %r12d
    jz .LminInsertionsneedopen2
    decl %r12d
    incl %ecx
    jmp .LminInsertionsl
.LminInsertionsneedopen2:
    incl %r13d
    incl %ecx
    jmp .LminInsertionsl
.LminInsertionsdn:
    movl %r12d, %eax
    addl %eax, %eax
    addl %r13d, %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

