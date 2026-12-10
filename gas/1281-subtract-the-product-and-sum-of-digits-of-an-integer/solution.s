# LeetCode 1281. Subtract the Product and Sum of Digits of an Integer
# int subtractProductAndSum(int n)
# 逐位分解，累计各位数字的乘积与和，最后相减。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  subtractProductAndSum
    .type   subtractProductAndSum, @function
subtractProductAndSum:
    movl    %edi, %eax              # 当前数字
    movl    $1, %ecx                # product = 1
    xorl    %r9d, %r9d              # sum = 0
.Lsp_loop:
    testl   %eax, %eax
    jz      .Lsp_done
    xorl    %edx, %edx
    movl    $10, %r8d
    divl    %r8d                    # eax = n/10, edx = digit
    imull   %edx, %ecx
    addl    %edx, %r9d
    jmp     .Lsp_loop
.Lsp_done:
    movl    %ecx, %eax
    subl    %r9d, %eax
    ret
    .size   subtractProductAndSum, .-subtractProductAndSum

    .section .note.GNU-stack,"",@progbits