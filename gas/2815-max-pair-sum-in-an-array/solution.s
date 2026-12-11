# LeetCode 2815. Max Pair Sum in an Array
# int maxSum(int *nums, int numsSize)
# 两个数的「最大数字」相同才能配对。枚举所有数对，取同组中最大的和。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxSum
    .type   maxSum, @function
maxSum:
    movl    $-1, %r11d              # 答案，未找到配对时为 -1
    xorl    %r8d, %r8d              # i

.Lms_outer:
    cmpl    %esi, %r8d
    jge     .Lms_done
    movl    (%rdi,%r8,4), %eax
    call    .Lmaxdigit
    movl    %eax, %r10d             # nums[i] 的最大数字
    movl    %r8d, %r9d
    incl    %r9d                    # j = i + 1

.Lms_inner:
    cmpl    %esi, %r9d
    jge     .Lms_next_i
    movl    (%rdi,%r9,4), %eax
    call    .Lmaxdigit
    cmpl    %r10d, %eax
    jne     .Lms_skip
    movl    (%rdi,%r8,4), %eax
    addl    (%rdi,%r9,4), %eax
    cmpl    %r11d, %eax
    jle     .Lms_skip
    movl    %eax, %r11d
.Lms_skip:
    incl    %r9d
    jmp     .Lms_inner

.Lms_next_i:
    incl    %r8d
    jmp     .Lms_outer

.Lms_done:
    movl    %r11d, %eax
    ret
    .size   maxSum, .-maxSum

# 输入 eax = 非负整数，输出 eax = 其十进制最大数字；保留 rcx、rdx、r8
.Lmaxdigit:
    pushq   %rcx
    pushq   %rdx
    pushq   %r8
    xorl    %ecx, %ecx              # 最大数字
    movl    $10, %r8d
.Lmd_loop:
    testl   %eax, %eax
    jz      .Lmd_done
    xorl    %edx, %edx
    divl    %r8d
    cmpl    %ecx, %edx
    jle     .Lmd_skip
    movl    %edx, %ecx
.Lmd_skip:
    jmp     .Lmd_loop
.Lmd_done:
    movl    %ecx, %eax
    popq    %r8
    popq    %rdx
    popq    %rcx
    ret

    .section .note.GNU-stack,"",@progbits