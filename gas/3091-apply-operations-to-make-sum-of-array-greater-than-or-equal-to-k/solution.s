# LeetCode 3091. Apply Operations to Make Sum of Array Greater Than or Equal to k
# int minOperationsSum(int k)
# 先把 1 增加到 x（x - 1 次），再复制 x 若干次。需要
# (copies + 1) * x >= k，枚举 x 取最小总操作数。
#
# System V AMD64 ABI: edi = k, 返回值 eax

    .text
    .globl  minOperationsSum
    .type   minOperationsSum, @function
minOperationsSum:
    movl    %edi, %r8d              # k
    movl    $0x7fffffff, %r9d       # best
    movl    $1, %ecx                # x
.Lmos_loop:
    cmpl    %r8d, %ecx
    jg      .Lmos_done
    movl    %r8d, %eax
    addl    %ecx, %eax
    decl    %eax                    # k + x - 1
    xorl    %edx, %edx
    divl    %ecx                    # ceil(k / x)
    decl    %eax                    # 复制次数
    leal    -1(%rcx), %edx          # x - 1 次自增
    addl    %edx, %eax
    cmpl    %r9d, %eax
    jge     .Lmos_next
    movl    %eax, %r9d
.Lmos_next:
    incl    %ecx
    jmp     .Lmos_loop
.Lmos_done:
    movl    %r9d, %eax
    ret
    .size   minOperationsSum, .-minOperationsSum

    .section .note.GNU-stack,"",@progbits