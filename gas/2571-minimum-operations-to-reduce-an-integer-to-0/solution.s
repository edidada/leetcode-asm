# LeetCode 2571. Minimum Operations to Reduce an Integer to 0
# int minOperations(int n)
# 从低位处理二进制位：遇到 1 时答案加一；若下一位也是 1，则先 +1 产生进位
# （把连续的 1 合并成一次减法），再右移一位继续。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  minOperations
    .type   minOperations, @function
minOperations:
    xorl    %ecx, %ecx              # 操作次数
.Lmo_loop:
    testl   %edi, %edi
    jz      .Lmo_done
    testl   $1, %edi
    jz      .Lmo_shift
    incl    %ecx
    testl   $2, %edi
    jz      .Lmo_shift
    incl    %edi                    # 连续 1：+1 进位
.Lmo_shift:
    shrl    $1, %edi
    jmp     .Lmo_loop
.Lmo_done:
    movl    %ecx, %eax
    ret
    .size   minOperations, .-minOperations

    .section .note.GNU-stack,"",@progbits