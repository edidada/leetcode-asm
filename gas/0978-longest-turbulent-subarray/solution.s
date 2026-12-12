# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 978. Longest Turbulent Subarray
    # int maxTurbulenceSize(int* arr, int arrSize)
    #
    # 相邻比较的符号交替出现即可延长湍流段，否则重新开始。
    .text
    .globl maxTurbulenceSize
maxTurbulenceSize:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl $1, %r13d  # 最优
    movl $1, %r14d  # 当前长度
    xorl %r15d, %r15d  # 上一个符号
    movl $1, %ecx  # i
.LmaxTurbulenceSizeloop:
    cmpl %r12d, %ecx
    jge .LmaxTurbulenceSizedone
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx  # 当前
    movl %ecx, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %eax  # 前一个
    xorl %r8d, %r8d
    cmpl %eax, %edx
    jg .LmaxTurbulenceSizeup
    jl .LmaxTurbulenceSizedn
    jmp .LmaxTurbulenceSizezero
.LmaxTurbulenceSizeup:
    movl $1, %r8d
    jmp .LmaxTurbulenceSizechk
.LmaxTurbulenceSizedn:
    movl $-1, %r8d
.LmaxTurbulenceSizechk:
    testl %r15d, %r15d
    jz .LmaxTurbulenceSizerestart
    movl %r15d, %eax
    imull %r8d, %eax
    cmpl $0, %eax
    jge .LmaxTurbulenceSizerestart
    incl %r14d
    jmp .LmaxTurbulenceSizeupd
.LmaxTurbulenceSizerestart:
    movl $2, %r14d
.LmaxTurbulenceSizeupd:
    movl %r8d, %r15d
    cmpl %r13d, %r14d
    jle .LmaxTurbulenceSizen
    movl %r14d, %r13d
.LmaxTurbulenceSizen:
    incl %ecx
    jmp .LmaxTurbulenceSizeloop
.LmaxTurbulenceSizezero:
    movl $1, %r14d
    xorl %r15d, %r15d
    incl %ecx
    jmp .LmaxTurbulenceSizeloop
.LmaxTurbulenceSizedone:
    movl %r13d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

