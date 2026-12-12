# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 999. Available Captures for Rook
    # int numRookCaptures(char **board, int boardSize, int *boardColSize)
    # 找到白车后沿上下左右四个方向前进，遇到第一个棋子：是黑兵就计一，是主教或其他就停。
    #
    # System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize
    .text
    .globl numRookCaptures
numRookCaptures:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # board
    xorl %r13d, %r13d  # 车所在行
    xorl %r14d, %r14d  # 车所在列
.LnumRookCapturesfind:
    cmpl $8, %r13d
    jge .LnumRookCapturesscan
    movslq %r13d, %rax
    movq (%r12,%rax,8), %rbx
    xorl %ecx, %ecx
.LnumRookCapturesfindcol:
    cmpl $8, %ecx
    jge .LnumRookCapturesfindnext
    cmpb $82, (%rbx,%rcx,1)
    je .LnumRookCapturesfound
    incl %ecx
    jmp .LnumRookCapturesfindcol
.LnumRookCapturesfindnext:
    incl %r13d
    jmp .LnumRookCapturesfind
.LnumRookCapturesfound:
    movl %ecx, %r14d
.LnumRookCapturesscan:
    xorl %r15d, %r15d  # 计数
    # 向上
    movl %r13d, %ebp
    decl %ebp
.LnumRookCapturesup:
    testl %ebp, %ebp
    js .LnumRookCapturesdowninit
    movslq %ebp, %rax
    movq (%r12,%rax,8), %rbx
    movzbl (%rbx,%r14,1), %eax
    cmpl $46, %eax
    je .LnumRookCapturesupnext
    cmpl $112, %eax
    jne .LnumRookCapturesdowninit
    incl %r15d
    jmp .LnumRookCapturesdowninit
.LnumRookCapturesupnext:
    decl %ebp
    jmp .LnumRookCapturesup
.LnumRookCapturesdowninit:
    movl %r13d, %ebp
    incl %ebp
.LnumRookCapturesdown:
    cmpl $8, %ebp
    jge .LnumRookCapturesleftinit
    movslq %ebp, %rax
    movq (%r12,%rax,8), %rbx
    movzbl (%rbx,%r14,1), %eax
    cmpl $46, %eax
    je .LnumRookCapturesdownnext
    cmpl $112, %eax
    jne .LnumRookCapturesleftinit
    incl %r15d
    jmp .LnumRookCapturesleftinit
.LnumRookCapturesdownnext:
    incl %ebp
    jmp .LnumRookCapturesdown
.LnumRookCapturesleftinit:
    movslq %r13d, %rax
    movq (%r12,%rax,8), %rbx
    movl %r14d, %ebp
    decl %ebp
.LnumRookCapturesleft:
    testl %ebp, %ebp
    js .LnumRookCapturesrightinit
    movzbl (%rbx,%rbp,1), %eax
    cmpl $46, %eax
    je .LnumRookCapturesleftnext
    cmpl $112, %eax
    jne .LnumRookCapturesrightinit
    incl %r15d
    jmp .LnumRookCapturesrightinit
.LnumRookCapturesleftnext:
    decl %ebp
    jmp .LnumRookCapturesleft
.LnumRookCapturesrightinit:
    movl %r14d, %ebp
    incl %ebp
.LnumRookCapturesright:
    cmpl $8, %ebp
    jge .LnumRookCapturesdone
    movzbl (%rbx,%rbp,1), %eax
    cmpl $46, %eax
    je .LnumRookCapturesrightnext
    cmpl $112, %eax
    jne .LnumRookCapturesdone
    incl %r15d
    jmp .LnumRookCapturesdone
.LnumRookCapturesrightnext:
    incl %ebp
    jmp .LnumRookCapturesright
.LnumRookCapturesdone:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

