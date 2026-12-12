# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3492. Maximum Containers on a Ship
    # int maxContainers(int n, int w, int maxWeight)
    # 船最多放 n*n 个集装箱，重量限制最多放 maxWeight/w 个，取两者较小值。
    #
    # System V AMD64 ABI: edi = n, esi = w, edx = maxWeight
    .text
    .globl maxContainers
maxContainers:
    movl %edi, %ecx
    imull %ecx, %ecx  # capacity = n * n
    movl %edx, %eax  # maxWeight
    xorl %edx, %edx
    divl %esi  # maxWeight / w
    cmpl %ecx, %eax
    jle .LmaxContainersdone
    movl %ecx, %eax
.LmaxContainersdone:
    ret
    .section .note.GNU-stack,"",@progbits

