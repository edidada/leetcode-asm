# LeetCode 2574. Left and Right Sum Differences
# int *leftRightDifference(int *nums, int numsSize, int *returnSize)
# 先求总和，再遍历维护左侧和，右侧和 = 总和 - 左侧和 - 当前元素，
# 结果为 |左侧和 - 右侧和|。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
# 返回值 rax 指向静态结果数组

    .text
    .globl  leftRightDifference
    .type   leftRightDifference, @function
leftRightDifference:
    movl    %esi, (%rdx)
    leaq    lrd_result(%rip), %r8

    xorl    %r9d, %r9d              # 总和
    xorl    %ecx, %ecx
.Llr_sum_loop:
    cmpl    %esi, %ecx
    jge     .Llr_build
    addl    (%rdi,%rcx,4), %r9d
    incl    %ecx
    jmp     .Llr_sum_loop

.Llr_build:
    xorl    %ecx, %ecx              # 下标
    xorl    %r10d, %r10d            # 左侧和
.Llr_build_loop:
    cmpl    %esi, %ecx
    jge     .Llr_done
    movl    %r9d, %eax
    subl    %r10d, %eax
    subl    (%rdi,%rcx,4), %eax     # 右侧和
    movl    %eax, %r11d
    subl    %r10d, %r11d            # 右侧和 - 左侧和
    testl   %r11d, %r11d
    jns     .Llr_store
    negl    %r11d
.Llr_store:
    movl    %r11d, (%r8,%rcx,4)
    addl    (%rdi,%rcx,4), %r10d
    incl    %ecx
    jmp     .Llr_build_loop

.Llr_done:
    movq    %r8, %rax
    ret
    .size   leftRightDifference, .-leftRightDifference

    .bss
    .align  4
lrd_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits