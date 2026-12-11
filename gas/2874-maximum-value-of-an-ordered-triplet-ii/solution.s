# LeetCode 2874. Maximum Value of an Ordered Triplet II
# long long maximumTripletValueII(int *nums, int numsSize)
# 维护前缀最大值 max_i 和历史最大差值 max_i - nums[j]，
# 枚举 k 时用 max_diff * nums[k] 更新答案。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  maximumTripletValueII
    .type   maximumTripletValueII, @function
maximumTripletValueII:
    movslq  (%rdi), %r8             # 前缀最大值
    xorl    %r9d, %r9d              # 历史最大差值
    xorl    %eax, %eax              # 答案
    movl    $1, %ecx                # j

.Lmtv2_loop:
    leal    -1(%rsi), %edx
    cmpl    %edx, %ecx
    jge     .Lmtv2_done

    movslq  (%rdi,%rcx,4), %r10
    movq    %r8, %r11
    subq    %r10, %r11              # max_i - nums[j]
    cmpq    %r9, %r11
    jle     .Lmtv2_no_diff
    movq    %r11, %r9
.Lmtv2_no_diff:
    movslq  4(%rdi,%rcx,4), %r10    # nums[j+1]
    movq    %r9, %r11
    imulq   %r10, %r11
    cmpq    %rax, %r11
    jle     .Lmtv2_no_ans
    movq    %r11, %rax
.Lmtv2_no_ans:
    movslq  (%rdi,%rcx,4), %r10
    cmpq    %r8, %r10
    jle     .Lmtv2_next
    movq    %r10, %r8
.Lmtv2_next:
    incl    %ecx
    jmp     .Lmtv2_loop

.Lmtv2_done:
    ret
    .size   maximumTripletValueII, .-maximumTripletValueII

    .section .note.GNU-stack,"",@progbits