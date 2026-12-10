# LeetCode 2216. Minimum Deletions to Make Array Beautiful
# int minDeletionBeauty(int *nums, int numsSize)
# 贪心：从左往右配对，若当前这对相等就删掉前一个（跳过它）；否则两个
# 一起保留并前进两格。最后若保留下来的个数是奇数，还要再删一个。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  minDeletionBeauty
    .type   minDeletionBeauty, @function
minDeletionBeauty:
    xorl    %eax, %eax              # 删除数
    xorl    %ecx, %ecx              # i
.Lmd_loop:
    leal    1(%rcx), %edx
    cmpl    %esi, %edx
    jge     .Lmd_tail
    movl    (%rdi,%rcx,4), %r8d
    cmpl    4(%rdi,%rcx,4), %r8d
    jne     .Lmd_keep_two
    incl    %eax                    # 相等：删掉前一个
    incl    %ecx
    jmp     .Lmd_loop
.Lmd_keep_two:
    addl    $2, %ecx
    jmp     .Lmd_loop
.Lmd_tail:
    movl    %esi, %edx
    subl    %eax, %edx              # 剩余长度
    testl   $1, %edx
    jz      .Lmd_done
    incl    %eax
.Lmd_done:
    ret
    .size   minDeletionBeauty, .-minDeletionBeauty

    .section .note.GNU-stack,"",@progbits