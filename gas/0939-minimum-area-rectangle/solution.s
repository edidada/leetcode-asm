# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 939. Minimum Area Rectangle
    # int minAreaRect(int** points, int pointsSize, int* pointsColSize)
    #
    # 枚举对角点对，再线性检查另外两个角是否在点集中，取最小面积。
    .text
    .globl minAreaRect
minAreaRect:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx  # points
    movl %esi, %r12d  # n
    movl $2147483647, %r13d  # 最优面积
    xorl %r14d, %r14d  # i
.LminAreaRectoi:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %r14d
    jge .LminAreaRectoid
    movslq %r14d, %rax
    movq (%rbx,%rax,8), %rsi
    movl (%rsi), %r8d  # xi
    movl 4(%rsi), %r9d  # yi
    movl %r14d, %ebp
    incl %ebp  # j
.LminAreaRectoj:
    cmpl %r12d, %ebp
    jge .LminAreaRectojd
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rsi
    movl (%rsi), %r10d  # xj
    movl 4(%rsi), %r11d  # yj
    cmpl %r8d, %r10d
    je .LminAreaRectojn
    cmpl %r9d, %r11d
    je .LminAreaRectojn
    # 检查 (xi,yj) 与 (xj,yi)
    xorl %ecx, %ecx  # k
    xorl %edx, %edx  # f1
    xorl %edi, %edi  # f2
.LminAreaRectfind:
    cmpl %r12d, %ecx
    jge .LminAreaRectfindd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rsi
    cmpl %r8d, (%rsi)
    jne .LminAreaRectk1
    cmpl %r11d, 4(%rsi)
    jne .LminAreaRectk1
    movl $1, %edx
    jmp .LminAreaRectknext
.LminAreaRectk1:
    cmpl %r10d, (%rsi)
    jne .LminAreaRectknext
    cmpl %r9d, 4(%rsi)
    jne .LminAreaRectknext
    movl $1, %edi
.LminAreaRectknext:
    incl %ecx
    testl %edx, %edx
    jz .LminAreaRectfind
    testl %edi, %edi
    jz .LminAreaRectfind
.LminAreaRectfindd:
    testl %edx, %edx
    jz .LminAreaRectojn
    testl %edi, %edi
    jz .LminAreaRectojn
    # 面积 = |xi-xj| * |yi-yj|
    movl %r8d, %eax
    subl %r10d, %eax
    movl %eax, %ecx
    negl %ecx
    cmpl %eax, %ecx
    jge .LminAreaRecta1
    movl %ecx, %eax
.LminAreaRecta1:
    movl %r9d, %edx
    subl %r11d, %edx
    movl %edx, %ecx
    negl %ecx
    cmpl %edx, %ecx
    jge .LminAreaRecta2
    movl %ecx, %edx
.LminAreaRecta2:
    imull %edx, %eax
    cmpl %r13d, %eax
    jge .LminAreaRectojn
    movl %eax, %r13d
.LminAreaRectojn:
    incl %ebp
    jmp .LminAreaRectoj
.LminAreaRectojd:
    incl %r14d
    jmp .LminAreaRectoi
.LminAreaRectoid:
    cmpl $2147483647, %r13d
    jne .LminAreaRectret
    xorl %r13d, %r13d
.LminAreaRectret:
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

