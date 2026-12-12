# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3588. Find Maximum Area of a Triangle
    # long long maxArea(int **coords, int coordsSize, int *coordsColSize)
    # 枚举所有三元组，用叉积求三角形面积的两倍：
    #   2*area = |(xj-xi)*(yk-yi) - (xk-xi)*(yj-yi)|
    # 取最大值；若不存在非零面积的三角形则返回 -1。
    #
    # System V AMD64 ABI: rdi = coords, esi = coordsSize, rdx = coordsColSize
    .text
    .globl maxArea
maxArea:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %r12  # coords
    movl %esi, %r13d  # n
    xorl %ebp, %ebp  # 最大面积 * 2
    xorl %ebx, %ebx  # i
.LmaxAreai_loop:
    cmpl %r13d, %ebx
    jge .LmaxAreadone
    movq (%r12,%rbx,8), %rax
    movslq (%rax), %rdx
    movq %rdx, (%rsp)  # xi
    movslq 4(%rax), %rdx
    movq %rdx, 8(%rsp)  # yi
    leal 1(%rbx), %r14d  # j
.LmaxAreaj_loop:
    cmpl %r13d, %r14d
    jge .LmaxAreanext_i
    movq (%r12,%r14,8), %rax
    movslq (%rax), %rdx
    movq %rdx, 16(%rsp)  # xj
    movslq 4(%rax), %rcx
    movq %rcx, 24(%rsp)  # yj
    subq (%rsp), %rdx
    movq %rdx, 32(%rsp)  # dxj
    subq 8(%rsp), %rcx
    movq %rcx, 40(%rsp)  # dyj
    leal 1(%r14), %r15d  # k
.LmaxAreak_loop:
    cmpl %r13d, %r15d
    jge .LmaxAreanext_j
    movq (%r12,%r15,8), %rax
    movslq (%rax), %rdx  # xk
    movslq 4(%rax), %rcx  # yk
    movq 32(%rsp), %r8
    movq %rcx, %r9
    subq 8(%rsp), %r9
    imulq %r9, %r8  # dxj * (yk - yi)
    movq %rdx, %r9
    subq (%rsp), %r9
    imulq 40(%rsp), %r9  # (xk - xi) * dyj
    subq %r9, %r8
    testq %r8, %r8
    jns .LmaxAreaabs_done
    negq %r8
.LmaxAreaabs_done:
    cmpq %rbp, %r8
    jle .LmaxAreanext_k
    movq %r8, %rbp
.LmaxAreanext_k:
    incl %r15d
    jmp .LmaxAreak_loop
.LmaxAreanext_j:
    incl %r14d
    jmp .LmaxAreaj_loop
.LmaxAreanext_i:
    incl %ebx
    jmp .LmaxAreai_loop
.LmaxAreadone:
    movq %rbp, %rax
    testq %rax, %rax
    jg .LmaxArearet
    movq $-1, %rax
.LmaxArearet:
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

