# LeetCode 2708. Maximum Strength of a Group
# long long maxStrength(int *nums, int numsSize)
# 非零元素全部相乘；若负数个数为奇数，去掉绝对值最小的负数。
# 同时处理只有一个负数 / 全为 0 等边界。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize，返回值 rax

    .text
    .globl  maxStrength
    .type   maxStrength, @function
maxStrength:
    cmpl    $1, %esi
    jne     .Lms_multi
    movslq  (%rdi), %rax
    ret

.Lms_multi:
    movq    $1, %r8                 # 乘积
    xorl    %r9d, %r9d              # 负数个数
    movabsq $0x8000000000000000, %r10   # 最接近 0 的负数
    xorl    %r11d, %r11d            # 非零个数
    xorl    %ecx, %ecx

.Lms_loop:
    cmpl    %esi, %ecx
    jge     .Lms_after
    movslq  (%rdi,%rcx,4), %rax
    testq   %rax, %rax
    jz      .Lms_next
    incl    %r11d
    imulq   %rax, %r8
    testq   %rax, %rax
    jns     .Lms_next
    incl    %r9d
    cmpq    %r10, %rax
    jle     .Lms_next
    movq    %rax, %r10
.Lms_next:
    incl    %ecx
    jmp     .Lms_loop

.Lms_after:
    testl   %r11d, %r11d
    jz      .Lms_zero
    testl   $1, %r9d
    jz      .Lms_ret
    cmpl    $1, %r11d
    je      .Lms_zero
    movq    %r8, %rax
    cqto
    idivq   %r10
    movq    %rax, %r8
.Lms_ret:
    movq    %r8, %rax
    ret
.Lms_zero:
    xorl    %eax, %eax
    ret
    .size   maxStrength, .-maxStrength

    .section .note.GNU-stack,"",@progbits