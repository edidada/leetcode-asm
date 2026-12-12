# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1491. Average Salary Excluding the Minimum and Maximum Salary
    # double average(int *salary, int salarySize)
    # 求和同时记录最大、最小值，(sum - max - min) / (n - 2)。
    #
    # System V AMD64 ABI: rdi = salary, esi = salarySize
    .text
    .globl average
average:
    movl (%rdi), %eax  # 初值取第一个元素
    movl %eax, %r8d  # min
    movl %eax, %r9d  # max
    movl $0, %eax  # sum
    xorl %ecx, %ecx
.Laverageloop:
    cmpl %esi, %ecx
    jge .Laveragecalc
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %edx
    addl %edx, %eax
    cmpl %r8d, %edx
    jge .Laveragenomin
    movl %edx, %r8d
.Laveragenomin:
    cmpl %r9d, %edx
    jle .Laveragenomax
    movl %edx, %r9d
.Laveragenomax:
    incl %ecx
    jmp .Laverageloop
.Laveragecalc:
    subl %r8d, %eax
    subl %r9d, %eax  # 去掉最值后的总和
    movl %esi, %edx
    subl $2, %edx
    cvtsi2sdl %eax, $xmm0
    cvtsi2sdl %edx, $xmm1
    divsd $xmm1, $xmm0
    ret
    .section .note.GNU-stack,"",@progbits

