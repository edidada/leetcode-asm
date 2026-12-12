# LeetCode 3028. Ant on the Boundary
# int returnToBoundaryCount(int *nums, int numsSize)
# 维护位置前缀和，每当一次移动后位置等于 0，就说明蚂蚁回到了边界。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  returnToBoundaryCount
    .type   returnToBoundaryCount, @function
returnToBoundaryCount:
    xorl    %eax, %eax              # 返回边界的次数
    xorl    %ecx, %ecx              # 当前位置
    xorl    %edx, %edx              # 下标
.Lrtb_loop:
    cmpl    %esi, %edx
    jge     .Lrtb_done
    addl    (%rdi,%rdx,4), %ecx
    jne     .Lrtb_next
    incl    %eax
.Lrtb_next:
    incl    %edx
    jmp     .Lrtb_loop
.Lrtb_done:
    ret
    .size   returnToBoundaryCount, .-returnToBoundaryCount

    .section .note.GNU-stack,"",@progbits