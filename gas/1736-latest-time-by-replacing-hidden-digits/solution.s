# LeetCode 1736. Latest Time by Replacing Hidden Digits
# char *maximumTime(char *time)
# 从左到右把问号替换成能得到的最大合法数字，直接原地修改。
#
# System V AMD64 ABI: rdi = time, 返回值 rax = 同一字符串指针

    .text
    .globl  maximumTime
    .type   maximumTime, @function
maximumTime:
    movq    %rdi, %rax              # 返回值就是原字符串

    cmpb    $63, (%rdi)             # '?' 小时十位
    jne     .Lmt_hour_ones
    movb    $50, (%rdi)             # '2'
    cmpb    $63, 1(%rdi)            # 个位未知时保持 2
    je      .Lmt_hour_ones
    cmpb    $52, 1(%rdi)            # 个位不小于 4 时十位只能取 1
    jl      .Lmt_hour_ones
    movb    $49, (%rdi)             # '1'

.Lmt_hour_ones:
    cmpb    $63, 1(%rdi)
    jne     .Lmt_minute_tens
    movb    $57, 1(%rdi)            # '9'
    cmpb    $50, (%rdi)             # 23 是最大小时
    jne     .Lmt_minute_tens
    movb    $51, 1(%rdi)            # '3'

.Lmt_minute_tens:
    cmpb    $63, 3(%rdi)
    jne     .Lmt_minute_ones
    movb    $53, 3(%rdi)            # '5'

.Lmt_minute_ones:
    cmpb    $63, 4(%rdi)
    jne     .Lmt_done
    movb    $57, 4(%rdi)            # '9'

.Lmt_done:
    ret
    .size   maximumTime, .-maximumTime

    .section .note.GNU-stack,"",@progbits