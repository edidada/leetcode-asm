# LeetCode 3207. Maximum Points After Enemy Battles
# long long maximumPoints(int *enemyEnergy, int enemyEnergySize, int currentEnergy)
# 最优策略：始终打最弱的敌人，并把其余敌人（从强到弱）转化为能量。
# 设最小能量为 mn，能量总和为 sum：
#   若 currentEnergy < mn，则无法开始，答案为 0；
#   否则答案为 (currentEnergy + sum - mn) / mn。
#
# System V AMD64 ABI: rdi = enemyEnergy, esi = enemyEnergySize,
#                     edx = currentEnergy, 返回值 rax

    .text
    .globl  maximumPoints
    .type   maximumPoints, @function
maximumPoints:
    testl   %esi, %esi
    jle     .Lmp_zero
    movl    $0x7fffffff, %ecx       # mn
    xorq    %r8, %r8                # sum
    xorl    %eax, %eax
.Lmp_loop:
    cmpl    %esi, %eax
    jge     .Lmp_calc
    movl    (%rdi,%rax,4), %r9d
    movslq  %r9d, %r10
    addq    %r10, %r8
    cmpl    %ecx, %r9d
    jge     .Lmp_next
    movl    %r9d, %ecx
.Lmp_next:
    incl    %eax
    jmp     .Lmp_loop
.Lmp_calc:
    cmpl    %ecx, %edx
    jl      .Lmp_zero
    movslq  %ecx, %r10              # mn
    movslq  %edx, %rax              # currentEnergy
    subq    %r10, %r8
    addq    %rax, %r8
    movq    %r8, %rax
    cqto
    idivq   %r10
    ret
.Lmp_zero:
    xorl    %eax, %eax
    ret
    .size   maximumPoints, .-maximumPoints

    .section .note.GNU-stack,"",@progbits