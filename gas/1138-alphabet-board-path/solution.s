# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1138. Alphabet Board Path
    # char* alphabetBoardPath(char* target)
    #
    # 棋盘 6 行 5 列，字母按行排列。每个目标字符先把目标坐标朝当前坐标靠拢：
    # 列往左（L）、行往上（U）、行往下（D）、列往右（R），最后补 '!'。
    # 先左后下这个顺序保证经过 'z'（最左下角、右侧全空）时不会越界。
    .text
    .globl alphabetBoardPath
alphabetBoardPath:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    xorl %ecx, %ecx
.LalphabetBoardPathsl:
    cmpb $0, (%rbx,%rcx,1)
    je .LalphabetBoardPathsd
    incl %ecx
    jmp .LalphabetBoardPathsl
.LalphabetBoardPathsd:
    movl %ecx, %r12d
    leaq (%rcx,%rcx,2), %rdi
    leaq 8(,%rdi,4), %rdi
    call malloc@PLT
    movq %rax, %r13
    movq %rax, %r14
    xorl %r15d, %r15d
    xorl %ebp, %ebp
    movq $0, (%rsp)
.LalphabetBoardPathloop:
    movl (%rsp), %ecx
    cmpl %r12d, %ecx
    jge .LalphabetBoardPathdone
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %eax
    subl $97, %eax
    xorl %edx, %edx
    movl $5, %r8d
    divl %r8d
    movl %eax, %r9d
    movl %edx, %r10d
.LalphabetBoardPathlu2:
    cmpl %r9d, %ebp
    jle .LalphabetBoardPathlu
    movb $85, (%r14)
    incq %r14
    decl %ebp
    jmp .LalphabetBoardPathlu2
.LalphabetBoardPathlu:
    cmpl %r10d, %r15d
    jle .LalphabetBoardPathdr
    movb $76, (%r14)
    incq %r14
    decl %r15d
    jmp .LalphabetBoardPathlu
.LalphabetBoardPathdr:
    cmpl %r9d, %ebp
    jge .LalphabetBoardPathdr2
    movb $68, (%r14)
    incq %r14
    incl %ebp
    jmp .LalphabetBoardPathdr
.LalphabetBoardPathdr2:
    cmpl %r10d, %r15d
    jge .LalphabetBoardPathdr3
    movb $82, (%r14)
    incq %r14
    incl %r15d
    jmp .LalphabetBoardPathdr2
.LalphabetBoardPathdr3:
    movb $33, (%r14)
    incq %r14
    incl (%rsp)
    jmp .LalphabetBoardPathloop
.LalphabetBoardPathdone:
    movb $0, (%r14)
    movq %r13, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

