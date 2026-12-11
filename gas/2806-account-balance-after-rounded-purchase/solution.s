# LeetCode 2806. Account Balance After Rounded Purchase
# int accountBalanceAfterPurchase(int purchaseAmount)
# 把消费金额四舍五入到最接近的 10（正好 5 时向上取整），
# 再用 100 减去该金额。
#
# System V AMD64 ABI: edi = purchaseAmount, 返回值 eax

    .text
    .globl  accountBalanceAfterPurchase
    .type   accountBalanceAfterPurchase, @function
accountBalanceAfterPurchase:
    leal    5(%rdi), %eax           # 加 5 实现 .5 向上取整
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx                    # eax = 四舍五入后的十位数
    imull   $10, %eax
    movl    $100, %edx
    subl    %eax, %edx
    movl    %edx, %eax
    ret
    .size   accountBalanceAfterPurchase, .-accountBalanceAfterPurchase

    .section .note.GNU-stack,"",@progbits