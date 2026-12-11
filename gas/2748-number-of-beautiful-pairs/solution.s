# LeetCode 2748. Number of Beautiful Pairs
# int countBeautifulPairs(int *nums, int numsSize)
# 枚举 i < j，取 nums[i] 的首位数字与 nums[j] 的末位数字，
# 若二者最大公约数为 1 则计数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  countBeautifulPairs
    .type   countBeautifulPairs, @function
countBeautifulPairs:
    xorl    %r11d, %r11d            # 答案
    xorl    %ecx, %ecx              # i

.Lcbp_outer:
    cmpl    %esi, %ecx
    jge     .Lcbp_done

    movl    (%rdi,%rcx,4), %r8d
.Lcbp_first:
    cmpl    $10, %r8d
    jl      .Lcbp_have_first
    xorl    %edx, %edx
    movl    %r8d, %eax
    movl    $10, %r9d
    divl    %r9d
    movl    %eax, %r8d              # 去掉最低位
    jmp     .Lcbp_first

.Lcbp_have_first:
    movl    %ecx, %r10d
    incl    %r10d                   # j = i + 1

.Lcbp_inner:
    cmpl    %esi, %r10d
    jge     .Lcbp_next_i

    movl    (%rdi,%r10,4), %eax
    xorl    %edx, %edx
    movl    $10, %r9d
    divl    %r9d                    # edx = nums[j] 的末位
    movl    %r8d, %eax              # a = 首位
    movl    %edx, %r9d              # b = 末位

.Lcbp_gcd:
    testl   %r9d, %r9d
    jz      .Lcbp_gcd_done
    xorl    %edx, %edx
    divl    %r9d                    # edx = a % b
    movl    %r9d, %eax
    movl    %edx, %r9d
    jmp     .Lcbp_gcd

.Lcbp_gcd_done:
    cmpl    $1, %eax
    jne     .Lcbp_skip
    incl    %r11d
.Lcbp_skip:
    incl    %r10d
    jmp     .Lcbp_inner

.Lcbp_next_i:
    incl    %ecx
    jmp     .Lcbp_outer

.Lcbp_done:
    movl    %r11d, %eax
    ret
    .size   countBeautifulPairs, .-countBeautifulPairs

    .section .note.GNU-stack,"",@progbits