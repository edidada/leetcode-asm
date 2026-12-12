# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3363. Find the Maximum Number of Fruits Collected
    # int maxCollectedFruits(int **fruits, int fruitsSize, int *fruitsColSize)
    # 第一个孩子被迫走主对角线。第二个孩子从右上角出发，只会在主对角线上方；
    # 第三个孩子从左下角出发，只会在主对角线下方。三者除终点外不重叠。
    # 分别对两个三角形做 DP，答案为对角线元素和 + dp[n-2][n-1] + dp[n-1][n-2]。
    #
    # System V AMD64 ABI: rdi = fruits, esi = n, rdx = fruitsColSize
    .bss
    .balign 4
fp_dp:
    .zero 1000000 * 4
    .text
    .globl maxCollectedFruits
maxCollectedFruits:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # fruits
    movl %esi, %r13d  # n
    cmpl $1, %r13d
    jg .LmaxCollectedFruitsnormal
    je .LmaxCollectedFruitsone
    xorl %eax, %eax
    jmp .LmaxCollectedFruitsepilogue
.LmaxCollectedFruitsone:
    movq (%r12), %rax
    movl (%rax), %eax
    jmp .LmaxCollectedFruitsepilogue
.LmaxCollectedFruitsnormal:
    leaq fp_dp(%rip), %rbx
    # 清空 n*n 的 DP 表，初始化为一个足够小的负数
    movq %rbx, %rdi
    movl $-1000000000, %eax
    movl %r13d, %ecx
    imull %r13d, %ecx
    rep stosl
    # dp[0][n-1] = fruits[0][n-1]
    movl %r13d, %eax
    decl %eax
    movq (%r12), %rcx
    movl (%rcx,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    # 第二个孩子：从右上到右下，遍历主对角线以上的格子
    movl $1, %r8d  # row
.LmaxCollectedFruitsrow1:
    cmpl %r13d, %r8d
    jge .LmaxCollectedFruitsphase2
    movl %r8d, %r9d
    incl %r9d  # col = row + 1
.LmaxCollectedFruitscol1:
    cmpl %r13d, %r9d
    jge .LmaxCollectedFruitsrow1_next
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r9d, %eax  # cur
    movl %eax, %edx
    subl %r13d, %edx  # cur - n
    movl (%rbx,%rdx,4), %r10d  # 正上方
    movl %edx, %ecx
    decl %ecx
    movl (%rbx,%rcx,4), %r11d  # 左上方
    cmpl %r10d, %r11d
    cmovgl %r11d, %r10d
    movl %r9d, %ecx
    incl %ecx
    cmpl %r13d, %ecx
    jge .LmaxCollectedFruitsno_right_up
    movl %edx, %ecx
    incl %ecx
    movl (%rbx,%rcx,4), %r11d  # 右上方
    cmpl %r10d, %r11d
    cmovgl %r11d, %r10d
.LmaxCollectedFruitsno_right_up:
    movq (%r12,%r8,8), %rax
    movl (%rax,%r9,4), %ecx
    addl %ecx, %r10d
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    movl %r10d, (%rbx,%rax,4)
    incl %r9d
    jmp .LmaxCollectedFruitscol1
.LmaxCollectedFruitsrow1_next:
    incl %r8d
    jmp .LmaxCollectedFruitsrow1
.LmaxCollectedFruitsphase2:
    # dp[n-1][0] = fruits[n-1][0]
    movl %r13d, %eax
    decl %eax  # n - 1
    movq (%r12,%rax,8), %rcx
    movl (%rcx), %edx
    imull %r13d, %eax  # (n - 1) * n
    movl %edx, (%rbx,%rax,4)
    # 第三个孩子：从左下到右下，遍历主对角线以下的格子
    movl $1, %r9d  # col
.LmaxCollectedFruitscol2:
    cmpl %r13d, %r9d
    jge .LmaxCollectedFruitsanswer
    movl %r9d, %r8d
    incl %r8d  # row = col + 1
.LmaxCollectedFruitsrow2:
    cmpl %r13d, %r8d
    jge .LmaxCollectedFruitscol2_next
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r9d, %eax  # cur
    movl %eax, %edx
    decl %edx  # cur - 1
    movl (%rbx,%rdx,4), %r10d  # 正左方
    movl %edx, %ecx
    subl %r13d, %ecx
    movl (%rbx,%rcx,4), %r11d  # 左上方
    cmpl %r10d, %r11d
    cmovgl %r11d, %r10d
    movl %r8d, %ecx
    incl %ecx
    cmpl %r13d, %ecx
    jge .LmaxCollectedFruitsno_left_down
    movl %eax, %ecx
    addl %r13d, %ecx
    decl %ecx  # (row+1)*n + (col-1)
    movl (%rbx,%rcx,4), %r11d  # 左下方
    cmpl %r10d, %r11d
    cmovgl %r11d, %r10d
.LmaxCollectedFruitsno_left_down:
    movq (%r12,%r8,8), %rax
    movl (%rax,%r9,4), %ecx
    addl %ecx, %r10d
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    movl %r10d, (%rbx,%rax,4)
    incl %r8d
    jmp .LmaxCollectedFruitsrow2
.LmaxCollectedFruitscol2_next:
    incl %r9d
    jmp .LmaxCollectedFruitscol2
.LmaxCollectedFruitsanswer:
    # dp[n-2][n-1]
    movl %r13d, %ecx
    decl %ecx  # n - 1
    movl %r13d, %eax
    subl $2, %eax
    imull %r13d, %eax
    addl %ecx, %eax
    movl (%rbx,%rax,4), %edx
    # dp[n-1][n-2]
    movl %r13d, %eax
    decl %eax
    imull %r13d, %eax
    addl %r13d, %eax
    subl $2, %eax
    addl (%rbx,%rax,4), %edx
    # 主对角线水果和
    xorl %esi, %esi
    xorl %ecx, %ecx
.LmaxCollectedFruitsdiag:
    cmpl %r13d, %ecx
    jge .LmaxCollectedFruitsdiag_done
    movq (%r12,%rcx,8), %rax
    movl (%rax,%rcx,4), %eax
    addl %eax, %esi
    incl %ecx
    jmp .LmaxCollectedFruitsdiag
.LmaxCollectedFruitsdiag_done:
    addl %edx, %esi
    movl %esi, %eax
.LmaxCollectedFruitsepilogue:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

