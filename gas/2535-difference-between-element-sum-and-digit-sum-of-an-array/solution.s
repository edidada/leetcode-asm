# LeetCode 2535. Difference Between Element Sum and Digit Sum of an Array
# int differenceOfSum(int *nums, int numsSize)
# 分别求出元素和与各位数字和，返回两者之差的绝对值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  differenceOfSum
    .type   differenceOfSum, @function
differenceOfSum:
    xorl    %r8d, %r8d              # 元素和
    xorl    %r9d, %r9d              # 数字和
    xorl    %ecx, %ecx

.Lds_loop:
    cmpl    %esi, %ecx
    jge     .Lds_done
    movl    (%rdi,%rcx,4), %r10d
    addl    %r10d, %r8d

    # 取绝对值后逐位累加
    movl    %r10d, %edx
    testl   %edx, %edx
    jns     .Lds_abs_ok
    negl    %edx
.Lds_abs_ok:
    testl   %edx, %edx
    jz      .Lds_next
    movl    $10, %r11d
.Lds_digit_loop:
    testl   %edx, %edx
    jz      .Lds_next
    movl    %edx, %eax
    xorl    %edx, %edx
    divl    %r11d
    addl    %edx, %r9d
    movl    %eax, %edx
    jmp     .Lds_digit_loop

.Lds_next:
    incl    %ecx
    jmp     .Lds_loop

.Lds_done:
    movl    %r8d, %eax
    subl    %r9d, %eax
    jns     .Lds_ret
    negl    %eax
.Lds_ret:
    ret
    .size   differenceOfSum, .-differenceOfSum

    .section .note.GNU-stack,"",@progbits