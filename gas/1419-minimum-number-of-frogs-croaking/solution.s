# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1419. Minimum Number of Frogs Croaking
    # int minNumberOfFrogs(char* croakOfFrogs)
    #
    # 用一个 5 级流水线统计同时进行中的叫声数量，任一字符不按顺序出现即非法。
    .text
    .globl minNumberOfFrogs
minNumberOfFrogs:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    xorl %r12d, %r12d  # c
    xorl %r13d, %r13d  # r
    xorl %r14d, %r14d  # o
    xorl %r15d, %r15d  # a
    xorl %r8d, %r8d  # k（已完成的不可再配对，直接丢弃）
    xorl %r9d, %r9d  # 同时进行中的最大数量
    xorl %r10d, %r10d  # 进行中的总量
    xorl %ecx, %ecx
.LminNumberOfFrogsl:
    movslq %ecx, %rax
    movzbl (%rbx,%rax,1), %eax
    testl %eax, %eax
    jz .LminNumberOfFrogsfin
    cmpl $99, %eax
    je .LminNumberOfFrogscc
    cmpl $114, %eax
    je .LminNumberOfFrogscr
    cmpl $111, %eax
    je .LminNumberOfFrogsco
    cmpl $97, %eax
    je .LminNumberOfFrogsca
    cmpl $107, %eax
    je .LminNumberOfFrogsck
    jmp .LminNumberOfFrogsbad
.LminNumberOfFrogscc:
    incl %r12d
    incl %r10d
    cmpl %r9d, %r10d
    jle .LminNumberOfFrogsnx
    movl %r10d, %r9d
    jmp .LminNumberOfFrogsnx
.LminNumberOfFrogscr:
    testl %r12d, %r12d
    jz .LminNumberOfFrogsbad
    decl %r12d
    incl %r13d
    jmp .LminNumberOfFrogsnx
.LminNumberOfFrogsco:
    testl %r13d, %r13d
    jz .LminNumberOfFrogsbad
    decl %r13d
    incl %r14d
    jmp .LminNumberOfFrogsnx
.LminNumberOfFrogsca:
    testl %r14d, %r14d
    jz .LminNumberOfFrogsbad
    decl %r14d
    incl %r15d
    jmp .LminNumberOfFrogsnx
.LminNumberOfFrogsck:
    testl %r15d, %r15d
    jz .LminNumberOfFrogsbad
    decl %r15d
    decl %r10d
.LminNumberOfFrogsnx:
    incl %ecx
    jmp .LminNumberOfFrogsl
.LminNumberOfFrogsfin:
    movl %r12d, %eax
    orl %r13d, %eax
    orl %r14d, %eax
    orl %r15d, %eax
    jnz .LminNumberOfFrogsbad
    movl %r9d, %eax
    jmp .LminNumberOfFrogsret
.LminNumberOfFrogsbad:
    movl $-1, %eax
.LminNumberOfFrogsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

