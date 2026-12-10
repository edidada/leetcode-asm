# LeetCode 2119. A Number After a Double Reversal
# bool isSameAfterReversals(int num)
# 反转两次能否还原，只取决于数字末尾是否为 0（0 本身除外）。
# 若末尾是 0，第一次反转会丢掉这些 0，第二次无法补回。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  isSameAfterReversals
    .type   isSameAfterReversals, @function
isSameAfterReversals:
    testl   %edi, %edi
    jz      .Lir_same               # 0 反转后仍然是 0
    movl    %edi, %eax
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx                    # edx = num % 10
    testl   %edx, %edx
    jz      .Lir_different          # 末尾是 0，无法还原
.Lir_same:
    movl    $1, %eax
    ret
.Lir_different:
    xorl    %eax, %eax
    ret
    .size   isSameAfterReversals, .-isSameAfterReversals

    .section .note.GNU-stack,"",@progbits