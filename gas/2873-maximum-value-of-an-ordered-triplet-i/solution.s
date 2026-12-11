# LeetCode 2873. Maximum Value of an Ordered Triplet I
# long long maximumTripletValue(int *nums, int numsSize)
# 暴力枚举 i < j < k，用 64 位计算 (nums[i] - nums[j]) * nums[k]。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  maximumTripletValue
    .type   maximumTripletValue, @function
maximumTripletValue:
    xorl    %eax, %eax              # 最大值
    xorl    %ecx, %ecx              # i
.Lmtv_outer:
    leal    -2(%rsi), %edx
    cmpl    %edx, %ecx
    jge     .Lmtv_done
    movl    %ecx, %r8d
    incl    %r8d                    # j
.Lmtv_middle:
    leal    -1(%rsi), %edx
    cmpl    %edx, %r8d
    jge     .Lmtv_next_i
    movl    %r8d, %r9d
    incl    %r9d                    # k
.Lmtv_inner:
    cmpl    %esi, %r9d
    jge     .Lmtv_next_j
    movslq  (%rdi,%rcx,4), %r10
    movslq  (%rdi,%r8,4), %r11
    subq    %r11, %r10
    movslq  (%rdi,%r9,4), %r11
    imulq   %r11, %r10
    cmpq    %rax, %r10
    jle     .Lmtv_next_k
    movq    %r10, %rax
.Lmtv_next_k:
    incl    %r9d
    jmp     .Lmtv_inner
.Lmtv_next_j:
    incl    %r8d
    jmp     .Lmtv_middle
.Lmtv_next_i:
    incl    %ecx
    jmp     .Lmtv_outer
.Lmtv_done:
    ret
    .size   maximumTripletValue, .-maximumTripletValue

    .section .note.GNU-stack,"",@progbits