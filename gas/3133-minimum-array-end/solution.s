# LeetCode 3133. Minimum Array End
# long long minEnd(int n, int x)
# 数组严格递增，且所有元素的按位与等于 x。因此每个元素都必须包含 x 的
# 全部 1 位；把所有这样的数从小到大排列，第 n 个就是把 n-1 的二进制位
# 依次填入 x 的 0 位。
#
# System V AMD64 ABI: edi = n, esi = x, 返回值 rax

    .text
    .globl  minEnd
    .type   minEnd, @function
minEnd:
    movl    %edi, %r9d
    decq    %r9                     # m = n - 1
    movl    %esi, %r8d              # result = x
    xorl    %edx, %edx              # 结果中的位下标
.Lme_loop:
    testq   %r9, %r9
    jz      .Lme_done
    btq     %rdx, %r8
    jc      .Lme_next               # x 中已是 1 的位跳过
    movq    %r9, %rax
    andl    $1, %eax
    testl   %eax, %eax
    jz      .Lme_skip
    btsq    %rdx, %r8
.Lme_skip:
    shrq    $1, %r9
.Lme_next:
    incl    %edx
    jmp     .Lme_loop
.Lme_done:
    movq    %r8, %rax
    ret
    .size   minEnd, .-minEnd

    .section .note.GNU-stack,"",@progbits