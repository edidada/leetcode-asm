# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1465. Maximum Area of a Piece of Cake
    # int maxArea(int h, int w, int* horizontalCuts, int horizontalCutsSize,
    #             int* verticalCuts, int verticalCutsSize)
    #
    # 把横纵切线排序，各自取最大间隔（含边界 0 与 h/w），相乘取模。
    .section .rodata
mod65:
    .quad 1000000007
    .text
cmp65:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp65lt
    jg .Lcmp65gt
    xorl %eax, %eax
    ret
.Lcmp65lt:
    movl $-1, %eax
    ret
.Lcmp65gt:
    movl $1, %eax
    ret
    .globl maxArea
maxArea:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movl %edi, (%rsp)  # h
    movl %esi, 4(%rsp)  # w
    movq %rdx, 8(%rsp)  # hcuts
    movl %ecx, 16(%rsp)  # hsize
    movq %r8, 24(%rsp)  # vcuts
    movl %r9d, 32(%rsp)  # vsize
    movq %rdx, %rdi
    movslq %ecx, %rsi
    movl $4, %edx
    leaq cmp65(%rip), %rcx
    call qsort@PLT
    movq 24(%rsp), %rdi
    movslq 32(%rsp), %rsi
    movl $4, %edx
    leaq cmp65(%rip), %rcx
    call qsort@PLT
    # 横向最大间隔
    movq 8(%rsp), %rbx
    movl 16(%rsp), %r12d
    xorl %r13d, %r13d  # prev
    xorl %r14d, %r14d  # best
    xorl %ecx, %ecx
.LmaxAreagh:
    cmpl %r12d, %ecx
    jge .LmaxAreaghd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movl %eax, %edx
    subl %r13d, %edx
    cmpl %r14d, %edx
    jle .LmaxAreaghn
    movl %edx, %r14d
.LmaxAreaghn:
    movl %eax, %r13d
    incl %ecx
    jmp .LmaxAreagh
.LmaxAreaghd:
    movl (%rsp), %eax
    subl %r13d, %eax
    cmpl %r14d, %eax
    jle .LmaxAreahv
    movl %eax, %r14d
.LmaxAreahv:
    # 纵向最大间隔
    movq 24(%rsp), %rbx
    movl 32(%rsp), %r12d
    xorl %r13d, %r13d
    xorl %r15d, %r15d
    xorl %ecx, %ecx
.LmaxAreagv:
    cmpl %r12d, %ecx
    jge .LmaxAreagvd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movl %eax, %edx
    subl %r13d, %edx
    cmpl %r15d, %edx
    jle .LmaxAreagvn
    movl %edx, %r15d
.LmaxAreagvn:
    movl %eax, %r13d
    incl %ecx
    jmp .LmaxAreagv
.LmaxAreagvd:
    movl 4(%rsp), %eax
    subl %r13d, %eax
    cmpl %r15d, %eax
    jle .LmaxAreamul
    movl %eax, %r15d
.LmaxAreamul:
    movq %r14, %rax
    imulq %r15, %rax
    movq mod65(%rip), %rcx
    xorl %edx, %edx
    divq %rcx
    movq %rdx, %rax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

