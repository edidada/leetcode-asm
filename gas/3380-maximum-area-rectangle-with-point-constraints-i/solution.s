# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3380. Maximum Area Rectangle With Point Constraints I
    # int maxRectangleArea(int **points, int pointsSize, int *pointsColSize)
    # 枚举两个点作为矩形的对角顶点，检查四个角是否都在点集中，
    # 且矩形内部与边界上恰好只有这四个点，取最大面积。
    #
    # System V AMD64 ABI: rdi = points, esi = pointsSize
    .text
    .globl maxRectangleArea
maxRectangleArea:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movl %esi, %r12d  # n
    movq $-1, 24(%rsp)  # best = -1
    xorl %ebx, %ebx  # i = 0
.LmaxRectangleAreaouter:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ebx
    jge .LmaxRectangleAreadone
    movq (%rdi,%rbx,8), %r8  # points[i]
    leal 1(%rbx), %ebp  # j = i + 1
.LmaxRectangleAreainner:
    cmpl %r12d, %ebp
    jge .LmaxRectangleAreanext_i
    movq (%rdi,%rbp,8), %r9  # points[j]
    # x1 = min(xi, xj), x2 = max(xi, xj)
    movl (%r8), %eax
    movl (%r9), %ecx
    cmpl %ecx, %eax
    je .LmaxRectangleAreanext_j
    jge .LmaxRectangleAreax_rev
    movl %eax, %r14d
    movl %ecx, %r15d
    jmp .LmaxRectangleAreax_ok
.LmaxRectangleAreax_rev:
    movl %ecx, %r14d
    movl %eax, %r15d
.LmaxRectangleAreax_ok:
    # y1 = min(yi, yj), y2 = max(yi, yj)
    movl 4(%r8), %eax
    movl 4(%r9), %ecx
    cmpl %ecx, %eax
    je .LmaxRectangleAreanext_j
    jge .LmaxRectangleAreay_rev
    movl %eax, 4(%rsp)  # y1
    movl %ecx, 8(%rsp)  # y2
    jmp .LmaxRectangleAreay_ok
.LmaxRectangleAreay_rev:
    movl %ecx, 4(%rsp)
    movl %eax, 8(%rsp)
.LmaxRectangleAreay_ok:
    movl $0, 12(%rsp)  # 落在闭矩形内的点数
    movl $0, 16(%rsp)  # 四个角是否存在（位标记）
    xorl %r13d, %r13d  # k = 0
.LmaxRectangleAreascan:
    cmpl %r12d, %r13d
    jge .LmaxRectangleAreascan_done
    movq (%rdi,%r13,8), %r10
    movl (%r10), %eax  # xk
    cmpl %r14d, %eax
    jl .LmaxRectangleAreascan_next
    cmpl %r15d, %eax
    jg .LmaxRectangleAreascan_next
    movl 4(%r10), %ecx  # yk
    cmpl 4(%rsp), %ecx
    jl .LmaxRectangleAreascan_next
    cmpl 8(%rsp), %ecx
    jg .LmaxRectangleAreascan_next
    incl 12(%rsp)
    cmpl %r14d, %eax
    jne .LmaxRectangleAreachk_x2
    cmpl 4(%rsp), %ecx
    jne .LmaxRectangleAreaf1b
    orl $1, 16(%rsp)
.LmaxRectangleAreaf1b:
    cmpl 8(%rsp), %ecx
    jne .LmaxRectangleAreascan_next
    orl $2, 16(%rsp)
    jmp .LmaxRectangleAreascan_next
.LmaxRectangleAreachk_x2:
    cmpl %r15d, %eax
    jne .LmaxRectangleAreascan_next
    cmpl 4(%rsp), %ecx
    jne .LmaxRectangleAreaf2b
    orl $4, 16(%rsp)
.LmaxRectangleAreaf2b:
    cmpl 8(%rsp), %ecx
    jne .LmaxRectangleAreascan_next
    orl $8, 16(%rsp)
.LmaxRectangleAreascan_next:
    incl %r13d
    jmp .LmaxRectangleAreascan
.LmaxRectangleAreascan_done:
    cmpl $4, 12(%rsp)
    jne .LmaxRectangleAreanext_j
    cmpl $15, 16(%rsp)
    jne .LmaxRectangleAreanext_j
    movl %r15d, %eax
    subl %r14d, %eax
    movl 8(%rsp), %ecx
    subl 4(%rsp), %ecx
    movslq %eax, %rax
    movslq %ecx, %rcx
    imulq %rcx, %rax
    cmpq 24(%rsp), %rax
    jle .LmaxRectangleAreanext_j
    movq %rax, 24(%rsp)
.LmaxRectangleAreanext_j:
    incl %ebp
    jmp .LmaxRectangleAreainner
.LmaxRectangleAreanext_i:
    incl %ebx
    jmp .LmaxRectangleAreaouter
.LmaxRectangleAreadone:
    movq 24(%rsp), %rax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

