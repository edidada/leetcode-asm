# LeetCode 2960. Count Tested Devices After Test Operations
# int countTestedDevices(int *batteryPercentages, int batteryPercentagesSize)
# 维护一个累计扣减量 dec。第 i 个设备实际电量为 battery[i] - dec，
# 若大于 0 则测试次数加一，并把 dec 加一（后续所有设备再减 1）。
#
# System V AMD64 ABI: rdi = batteryPercentages, esi = size

    .text
    .globl  countTestedDevices
    .type   countTestedDevices, @function
countTestedDevices:
    xorl    %eax, %eax              # tested
    xorl    %ecx, %ecx              # index
    xorl    %r8d, %r8d              # 累计扣减量

.Lctd_loop:
    cmpl    %esi, %ecx
    jge     .Lctd_done
    movl    (%rdi,%rcx,4), %edx
    subl    %r8d, %edx
    cmpl    $0, %edx
    jle     .Lctd_next
    incl    %eax
    incl    %r8d
.Lctd_next:
    incl    %ecx
    jmp     .Lctd_loop

.Lctd_done:
    ret
    .size   countTestedDevices, .-countTestedDevices

    .section .note.GNU-stack,"",@progbits