# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3932. Count K-th Roots in a Range
    # int countKthRoots(int l, int r, int k)
    # k = 1 时区间内所有整数都是 1 次幂；否则从 1 开始枚举底数，累乘 k 次后判断是否落在区间。
    #
    # System V AMD64 ABI: edi = l, esi = r, edx = k
    .text
    .globl countKthRoots
countKthRoots:
    pushq %r12
    pushq %r13
    movslq %edi, %r8  # l
    movslq %esi, %r9  # r
    movl %edx, %r13d  # k
    cmpl $1, %r13d
    jne .LcountKthRootsloop
    movq %r9, %rax
    subq %r8, %rax
    incq %rax
    jmp .LcountKthRootsout
.LcountKthRootsloop:
    xorl %r12d, %r12d  # 计数
    movl $1, %r10d  # x
.LcountKthRootseach:
    movslq %r10d, %r11
    movq $1, %rcx
    xorl %edi, %edi
.LcountKthRootspow:
    cmpl %r13d, %edi
    jge .LcountKthRootscheck
    imulq %r11, %rcx
    jo .LcountKthRootsdone
    incl %edi
    jmp .LcountKthRootspow
.LcountKthRootscheck:
    cmpq %r9, %rcx
    jg .LcountKthRootsdone
    cmpq %r8, %rcx
    jl .LcountKthRootsnext
    incl %r12d
.LcountKthRootsnext:
    incl %r10d
    jmp .LcountKthRootseach
.LcountKthRootsdone:
    movq %r12, %rax
.LcountKthRootsout:
    popq %r13
    popq %r12
    ret
    .section .note.GNU-stack,"",@progbits

