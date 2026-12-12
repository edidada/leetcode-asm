# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3809. Best Reachable Tower
    # int *bestTower(int **towers, int towersSize, int *towersColSize, int *center,
    #                int centerSize, int radius, int *returnSize)
    # 按曼哈顿距离筛出可达塔，取 q 最大者；q 相同取坐标字典序最小的；无解返回 {-1, -1}。
    #
    # System V AMD64 ABI: rdi = towers, esi = towersSize, rdx = towersColSize,
    #                      rcx = center, r8d = centerSize, r9d = radius,
    #                      第 7 个参数 returnSize 在 [rsp + 8]
    .bss
    .balign 4
bt_bestq:
    .zero 1 * 4
bt_bestx:
    .zero 1 * 4
bt_besty:
    .zero 1 * 4
bt_res:
    .zero 2 * 4
    .text
    .globl bestTower
bestTower:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # towers
    movl %esi, %r13d  # towersSize
    movslq (%rcx), %rbx  # cx
    movslq 4(%rcx), %rbp  # cy
    movslq %r9d, %r14  # radius
    movl $-1, bt_bestq(%rip)
    movl $-1, bt_bestx(%rip)
    movl $-1, bt_besty(%rip)
    xorl %r15d, %r15d  # 下标
.LbestTowerloop:
    cmpl %r13d, %r15d
    jge .LbestTowerfin
    movq (%r12,%r15,8), %rsi
    movslq (%rsi), %rax  # x
    movslq 4(%rsi), %rdx  # y
    movslq 8(%rsi), %rcx  # q
    movq %rax, %rdi
    subq %rbx, %rdi
    movq %rdi, %r8
    sarq $63, %r8
    xorq %r8, %rdi
    subq %r8, %rdi
    movq %rdx, %r9
    subq %rbp, %r9
    movq %r9, %r8
    sarq $63, %r8
    xorq %r8, %r9
    subq %r8, %r9
    addq %r9, %rdi  # 曼哈顿距离
    cmpq %r14, %rdi
    jg .LbestTowernext
    movl bt_bestq(%rip), %r8d
    cmpl %r8d, %ecx
    jg .LbestTowertake
    jl .LbestTowernext
    movl bt_bestx(%rip), %r8d
    cmpl %r8d, %eax
    jl .LbestTowertake
    jg .LbestTowernext
    movl bt_besty(%rip), %r8d
    cmpl %r8d, %edx
    jge .LbestTowernext
.LbestTowertake:
    movl %ecx, bt_bestq(%rip)
    movl %eax, bt_bestx(%rip)
    movl %edx, bt_besty(%rip)
.LbestTowernext:
    incl %r15d
    jmp .LbestTowerloop
.LbestTowerfin:
    movq 56(%rsp), %rdi  # returnSize
    movl $2, (%rdi)
    movl bt_bestx(%rip), %ecx
    movl bt_besty(%rip), %edx
    movl %ecx, bt_res(%rip)
    movl %edx, bt_res+4(%rip)
    leaq bt_res(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

