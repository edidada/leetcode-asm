# LeetCode 2739. Total Distance Traveled
# int distanceTraveled(int mainTank, int additionalTank)
# 每消耗 5 升主油箱的油，可以额外加入 1 升（最多 additionalTank 次）。
# 模拟：剩余油量 >= 5 且还有额外油时，净消耗 4 升、总油量 +1。
#
# System V AMD64 ABI: edi = mainTank, esi = additionalTank, 返回值 eax

    .text
    .globl  distanceTraveled
    .type   distanceTraveled, @function
distanceTraveled:
    movl    %edi, %eax              # 总油量（升）
    movl    %edi, %ecx              # 当前剩余油量

.Ldt_loop:
    cmpl    $5, %ecx
    jl      .Ldt_done
    testl   %esi, %esi
    jle     .Ldt_done
    subl    $4, %ecx                # 消耗 5 升，补入 1 升
    decl    %esi
    incl    %eax
    jmp     .Ldt_loop

.Ldt_done:
    imull   $10, %eax               # 每升行驶 10 公里
    ret
    .size   distanceTraveled, .-distanceTraveled

    .section .note.GNU-stack,"",@progbits