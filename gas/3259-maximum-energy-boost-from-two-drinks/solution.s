# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3259. Maximum Energy Boost From Two Drinks
    # long long maxEnergyBoost(int *energyDrinkA, int aSize, int *energyDrinkB, int bSize)
    # 设 A[i] 为“第 i 小时之后处于 A 计划”的最大能量，B[i] 同理。
    # 切换饮料需要空出一小时，因此：
    #   A[i] = max(A[i-1] + energyDrinkA[i], B[i-1])
    #   B[i] = max(B[i-1] + energyDrinkB[i], A[i-1])
    # 第二个分支表示切换时这一小时作为“净化”不获取能量。
    #
    # System V AMD64 ABI: rdi = energyDrinkA, esi = aSize,
    #                     rdx = energyDrinkB, ecx = bSize
    .bss
    .balign 8
e_dpA:
    .zero 100005 * 8
e_dpB:
    .zero 100005 * 8
    .text
    .globl maxEnergyBoost
maxEnergyBoost:
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %r12  # A
    movq %rdx, %r13  # B
    movl %esi, %r14d  # n
    testl %r14d, %r14d
    jle .LmaxEnergyBoostzero
    # 清空静态数组
    leaq e_dpA(%rip), %rdi
    xorl %eax, %eax
    movl %r14d, %ecx
    rep stosq
    leaq e_dpB(%rip), %rdi
    movl %r14d, %ecx
    xorl %eax, %eax
    rep stosq
    movslq (%r12), %rax
    leaq e_dpA(%rip), %rsi
    movq %rax, (%rsi)
    movslq (%r13), %rax
    leaq e_dpB(%rip), %rdi
    movq %rax, (%rdi)
    movl $1, %ecx
.LmaxEnergyBoostloop:
    cmpl %r14d, %ecx
    jge .LmaxEnergyBoostanswer
    leaq e_dpA(%rip), %rsi
    leaq e_dpB(%rip), %rdi
    movq -8(%rsi,%rcx,8), %rax  # old A
    movq -8(%rdi,%rcx,8), %rdx  # old B
    # newA = max(oldA + a[i], oldB)
    movslq (%r12,%rcx,4), %r8
    addq %rax, %r8
    cmpq %r8, %rdx
    cmovgq %rdx, %r8
    # newB = max(oldB + b[i], oldA)
    movslq (%r13,%rcx,4), %r9
    addq %rdx, %r9
    cmpq %r9, %rax
    cmovgq %rax, %r9
    movq %r8, (%rsi,%rcx,8)
    movq %r9, (%rdi,%rcx,8)
    incl %ecx
    jmp .LmaxEnergyBoostloop
.LmaxEnergyBoostanswer:
    leaq e_dpA(%rip), %rsi
    leaq e_dpB(%rip), %rdi
    movl %r14d, %edx
    decl %edx
    movq (%rsi,%rdx,8), %rax
    movq (%rdi,%rdx,8), %rcx
    cmpq %rax, %rcx
    cmovgq %rcx, %rax
    jmp .LmaxEnergyBoostret
.LmaxEnergyBoostzero:
    xorl %eax, %eax
.LmaxEnergyBoostret:
    popq %r14
    popq %r13
    popq %r12
    ret
    .section .note.GNU-stack,"",@progbits

