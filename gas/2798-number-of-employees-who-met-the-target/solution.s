# LeetCode 2798. Number of Employees Who Met the Target
# int numberOfEmployeesWhoMetTarget(int *hours, int hoursSize, int target)
# 统计工作时长大于等于 target 的员工人数。
#
# System V AMD64 ABI: rdi = hours, esi = hoursSize, edx = target

    .text
    .globl  numberOfEmployeesWhoMetTarget
    .type   numberOfEmployeesWhoMetTarget, @function
numberOfEmployeesWhoMetTarget:
    xorl    %eax, %eax              # 计数
    xorl    %ecx, %ecx

.Lne_loop:
    cmpl    %esi, %ecx
    jge     .Lne_done
    cmpl    %edx, (%rdi,%rcx,4)
    jl      .Lne_skip
    incl    %eax
.Lne_skip:
    incl    %ecx
    jmp     .Lne_loop

.Lne_done:
    ret
    .size   numberOfEmployeesWhoMetTarget, .-numberOfEmployeesWhoMetTarget

    .section .note.GNU-stack,"",@progbits