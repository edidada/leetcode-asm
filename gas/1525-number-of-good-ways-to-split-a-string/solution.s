# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1525. Number of Good Ways to Split a String
    # int numSplits(char* s)
    #
    # 统计左右两侧不同字符数，从左到右移动分割点并比较。
    .bss
cl1525:
    .zero 26 * 4
cr1525:
    .zero 26 * 4
    .text
    .globl numSplits
numSplits:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    leaq cl1525(%rip), %r12
    leaq cr1525(%rip), %r13
    xorl %eax, %eax
    movl $26, %ecx
    movq %r12, %rdi
    rep stosl
    movq %r13, %rdi
    movl $26, %ecx
    rep stosl
    xorl %ecx, %ecx
.LnumSplitscnt:
    movzbl (%rbx,%rcx,1), %eax
    testl %eax, %eax
    jz .LnumSplitscntd
    subl $97, %eax
    movslq %eax, %rdx
    incl (%r13,%rdx,4)
    incl %ecx
    jmp .LnumSplitscnt
.LnumSplitscntd:
    movl %ecx, %r14d  # 长度
    xorl %r8d, %r8d  # 左不同数
    xorl %r9d, %r9d  # 右不同数
    xorl %ecx, %ecx
.LnumSplitsrd:
    cmpl $26, %ecx
    jge .LnumSplitsrdd
    movslq %ecx, %rax
    cmpl $0, (%r13,%rax,4)
    jle .LnumSplitsrdn
    incl %r9d
.LnumSplitsrdn:
    incl %ecx
    jmp .LnumSplitsrd
.LnumSplitsrdd:
    xorl %r15d, %r15d  # 答案
    xorl %ecx, %ecx
.LnumSplitssp:
    movl %r14d, %eax
    decl %eax
    cmpl %eax, %ecx
    jge .LnumSplitsspd
    movzbl (%rbx,%rcx,1), %eax
    subl $97, %eax
    movslq %eax, %rdx
    incl (%r12,%rdx,4)
    cmpl $1, (%r12,%rdx,4)
    jne .LnumSplitsnleft
    incl %r8d
.LnumSplitsnleft:
    decl (%r13,%rdx,4)
    cmpl $0, (%r13,%rdx,4)
    jne .LnumSplitsnright
    decl %r9d
.LnumSplitsnright:
    cmpl %r9d, %r8d
    jne .LnumSplitsspn
    incl %r15d
.LnumSplitsspn:
    incl %ecx
    jmp .LnumSplitssp
.LnumSplitsspd:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

