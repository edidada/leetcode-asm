# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1432. Max Difference You Can Get From Changing an Integer
    # int maxDiff(int num)
    #
    # 先把数字拆成十进制各位，再分别做一次"同数字全替换"得到最大值与最小值。
    .bss
dig32:
    .zero 16 * 4
    .text
    .globl maxDiff
maxDiff:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    leaq dig32(%rip), %rbx
    movl %edi, %eax
    xorl %ecx, %ecx
.LmaxDiffext:
    testl %eax, %eax
    jz .LmaxDiffextd
    xorl %edx, %edx
    movl $10, %esi
    divl %esi
    movslq %ecx, %rdi
    movl %edx, (%rbx,%rdi,4)
    incl %ecx
    jmp .LmaxDiffext
.LmaxDiffextd:
    movl %ecx, %r12d  # 位数
    # 最大值：从最高位找第一个不是 9 的数字
    movl $-1, %r13d
    movl %r12d, %ecx
    decl %ecx
.LmaxDiffmxd:
    testl %ecx, %ecx
    js .LmaxDiffmxdd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    cmpl $9, %eax
    je .LmaxDiffmxdn
    movl %eax, %r13d
    jmp .LmaxDiffmxdd
.LmaxDiffmxdn:
    decl %ecx
    jmp .LmaxDiffmxd
.LmaxDiffmxdd:
    xorl %r14d, %r14d  # 最大值
    movl $1, %r15d
    xorl %ecx, %ecx
.LmaxDiffmvl:
    cmpl %r12d, %ecx
    jge .LmaxDiffmvld
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    cmpl %r13d, %eax
    jne .LmaxDiffmvk
    movl $9, %eax
.LmaxDiffmvk:
    imull %r15d, %eax
    addl %eax, %r14d
    imull $10, %r15d, %r15d
    incl %ecx
    jmp .LmaxDiffmvl
.LmaxDiffmvld:
    # 最小值：最高位不是 1 就替换成 1；否则把最高位之后第一个非 0/非 1 的数字替换成 0
    movl %r12d, %ecx
    decl %ecx
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movl $-1, %r13d
    movl $0, %r9d
    cmpl $1, %eax
    je .LmaxDifffind2
    movl %eax, %r13d
    movl $1, %r9d
    jmp .LmaxDiffmnd
.LmaxDifffind2:
    decl %ecx
.LmaxDifff2l:
    testl %ecx, %ecx
    js .LmaxDiffmnd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    testl %eax, %eax
    jz .LmaxDifff2n
    cmpl $1, %eax
    je .LmaxDifff2n
    movl %eax, %r13d
    jmp .LmaxDiffmnd
.LmaxDifff2n:
    decl %ecx
    jmp .LmaxDifff2l
.LmaxDiffmnd:
    xorl %r8d, %r8d  # 最小值
    movl $1, %r15d
    xorl %ecx, %ecx
.LmaxDiffmnl:
    cmpl %r12d, %ecx
    jge .LmaxDiffmnld
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    cmpl %r13d, %eax
    jne .LmaxDiffmnk
    movl %r9d, %eax
.LmaxDiffmnk:
    imull %r15d, %eax
    addl %eax, %r8d
    imull $10, %r15d, %r15d
    incl %ecx
    jmp .LmaxDiffmnl
.LmaxDiffmnld:
    movl %r14d, %eax
    subl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

