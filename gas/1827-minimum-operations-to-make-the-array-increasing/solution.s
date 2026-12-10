# LeetCode 1827. Minimum Operations to Make the Array Increasing
# int minOperationsIncreasing(int *nums, int numsSize)
# 贪心：从左到右保证每个元素严格大于前一个；不足时把当前元素抬高到 prev+1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minOperationsIncreasing
    .type   minOperationsIncreasing, @function
minOperationsIncreasing:
    xorl    %eax, %eax              # 总操作数
    movl    (%rdi), %edx            # 前一个有效值
    movl    $1, %ecx

.Lmi_loop:
    cmpl    %esi, %ecx
    jge     .Lmi_done
    movl    (%rdi,%rcx,4), %r8d
    cmpl    %edx, %r8d
    jg      .Lmi_already_bigger

    leal    1(%rdx), %r9d           # 需要达到的值
    subl    %r8d, %r9d              # 需要增加的量
    addl    %r9d, %eax
    incl    %edx                    # 更新前一个有效值
    jmp     .Lmi_next

.Lmi_already_bigger:
    movl    %r8d, %edx

.Lmi_next:
    incl    %ecx
    jmp     .Lmi_loop

.Lmi_done:
    ret
    .size   minOperationsIncreasing, .-minOperationsIncreasing

    .section .note.GNU-stack,"",@progbits