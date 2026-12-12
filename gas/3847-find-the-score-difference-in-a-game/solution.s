# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3847. Find the Score Difference in a Game
    # int scoreDifference(int *nums, int numsSize)
    # 逐局模拟：本局得分为奇数则交换攻守；计数器每到 6（第 6、12… 局）再交换一次；
    # 然后把本局得分加给当前进攻方。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl scoreDifference
scoreDifference:
    pushq %rbx
    xorl %r8d, %r8d  # 玩家 1 得分
    xorl %r9d, %r9d  # 玩家 2 得分
    movl $1, %r10d  # 当前进攻方
    movl %esi, %r11d  # n
    xorl %ebx, %ebx  # 局数模 6 计数器
    xorl %ecx, %ecx
.LscoreDifferenceloop:
    cmpl %r11d, %ecx
    jge .LscoreDifferencedone
    movl (%rdi,%rcx,4), %eax
    testl $1, %eax
    jz .LscoreDifferencesixth
    xorl $3, %r10d  # 1 <-> 2
.LscoreDifferencesixth:
    incl %ebx
    cmpl $6, %ebx
    jne .LscoreDifferenceadd
    xorl %ebx, %ebx
    xorl $3, %r10d
.LscoreDifferenceadd:
    cmpl $1, %r10d
    jne .LscoreDifferencep2
    movslq %eax, %rdx
    addq %rdx, %r8
    jmp .LscoreDifferencenext
.LscoreDifferencep2:
    movslq %eax, %rdx
    addq %rdx, %r9
.LscoreDifferencenext:
    incl %ecx
    jmp .LscoreDifferenceloop
.LscoreDifferencedone:
    movq %r8, %rax
    subq %r9, %rax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

