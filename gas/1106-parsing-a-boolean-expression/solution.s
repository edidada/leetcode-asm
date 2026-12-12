# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1106. Parsing A Boolean Expression
    # bool parseBoolExpr(char* expression)
    #
    # 递归下降：读到 t/f 直接返回；读到 ! & | 就跳过左括号，
    # 逐个解析由逗号分隔的子表达式，按运算符求值，最后吃掉右括号。
    .bss
    .balign 4
pb_i:
    .zero 1 * 4
    .data
pb_s:
    .quad 0
    .text
    .globl parseBoolExpr
parseBoolExpr:
    pushq %rbx
    pushq %r12
    movq %rdi, pb_s(%rip)
    movl $0, pb_i(%rip)
    call pb_expr
    popq %r12
    popq %rbx
    ret
    # int pb_expr(void)
pb_expr:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq pb_s(%rip), %rbx
    movslq pb_i(%rip), %r12
    movzbl (%rbx,%r12,1), %eax
    incl %r12d
    cmpb $116, %al
    jne .Lpb_exprf
    movl $1, %eax
    jmp .Lpb_exprstore
.Lpb_exprf:
    cmpb $102, %al
    jne .Lpb_exprop
    xorl %eax, %eax
    jmp .Lpb_exprstore
.Lpb_exprop:
    movzbl %al, %r13d
    incl %r12d
    cmpl $33, %r13d
    je .Lpb_exprnot
    cmpl $38, %r13d
    je .Lpb_exprand
    movl $0, %r14d
    jmp .Lpb_exprloop
.Lpb_exprand:
    movl $1, %r14d
.Lpb_exprloop:
    movl %r12d, pb_i(%rip)
    call pb_expr
    movl pb_i(%rip), %r12d
    cmpl $38, %r13d
    jne .Lpb_exprorv
    andl %eax, %r14d
    jmp .Lpb_exprsep
.Lpb_exprorv:
    orl %eax, %r14d
.Lpb_exprsep:
    movzbl (%rbx,%r12,1), %eax
    incl %r12d
    cmpb $44, %al
    je .Lpb_exprloop
    movl %r14d, %eax
    jmp .Lpb_exprstore
.Lpb_exprnot:
    movl %r12d, pb_i(%rip)
    call pb_expr
    movl pb_i(%rip), %r12d
    movzbl (%rbx,%r12,1), %ecx
    incl %r12d
    xorl $1, %eax
.Lpb_exprstore:
    movl %r12d, pb_i(%rip)
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

