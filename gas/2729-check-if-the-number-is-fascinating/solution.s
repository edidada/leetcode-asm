# LeetCode 2729. Check if The Number is Fascinating
# bool isFascinating(int n)
# 把 n、2n、3n 的十进制数字逐位统计。要求每个数字 1..9 恰好出现一次，
# 且不能出现 0 或重复数字。
#
# System V AMD64 ABI: edi = n, 返回值 eax = 0/1

    .text
    .globl  isFascinating
    .type   isFascinating, @function
isFascinating:
    leaq    fascinating_count(%rip), %r8
    xorl    %ecx, %ecx
.Lif_zero:
    cmpl    $10, %ecx
    jge     .Lif_init
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lif_zero

.Lif_init:
    movl    %edi, %r9d              # n
    movl    $1, %r10d               # 倍数

.Lif_outer:
    cmpl    $3, %r10d
    jg      .Lif_verify
    movl    %r9d, %eax
    imull   %r10d, %eax             # value = n * multiplier

.Lif_digits:
    testl   %eax, %eax
    jz      .Lif_next
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx                    # edx = 最低位数字
    testl   %edx, %edx
    jz      .Lif_bad                # 出现 0 不合法
    cmpb    $0, (%r8,%rdx)
    jne     .Lif_bad                # 数字重复
    movb    $1, (%r8,%rdx)
    jmp     .Lif_digits

.Lif_next:
    incl    %r10d
    jmp     .Lif_outer

.Lif_verify:
    movl    $1, %ecx
.Lif_verify_loop:
    cmpl    $9, %ecx
    jg      .Lif_yes
    cmpb    $1, (%r8,%rcx)
    jne     .Lif_bad
    incl    %ecx
    jmp     .Lif_verify_loop

.Lif_yes:
    movl    $1, %eax
    ret
.Lif_bad:
    xorl    %eax, %eax
    ret
    .size   isFascinating, .-isFascinating

    .bss
fascinating_count:
    .zero   10

    .section .note.GNU-stack,"",@progbits