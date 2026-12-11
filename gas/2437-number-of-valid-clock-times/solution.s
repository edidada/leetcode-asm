# LeetCode 2437. Number of Valid Clock Times
# int countTime(char *time)
# 枚举 00:00 到 23:59 的所有 1440 个时刻，逐位与模式比较，
# '?' 可以匹配任意数字，':' 必须匹配。
#
# System V AMD64 ABI: rdi = time, 返回值 eax

    .text
    .globl  countTime
    .type   countTime, @function
countTime:
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12              # time
    xorl    %r8d, %r8d              # 合法时刻数
    xorl    %r9d, %r9d              # 小时
.Lct_hour:
    cmpl    $24, %r9d
    jge     .Lct_done
    xorl    %r10d, %r10d            # 分钟
.Lct_minute:
    cmpl    $60, %r10d
    jge     .Lct_next_hour

    movl    %r9d, %eax              # 小时的十位、个位
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    addb    $48, %al                # '0'
    movb    %dl, %r13b
    addb    $48, %r13b

    cmpb    $63, (%r12)             # '?'
    je      .Lct_hour_tens_ok
    cmpb    %al, (%r12)
    jne     .Lct_next_minute
.Lct_hour_tens_ok:
    cmpb    $63, 1(%r12)
    je      .Lct_hour_ones_ok
    cmpb    %r13b, 1(%r12)
    jne     .Lct_next_minute
.Lct_hour_ones_ok:
    cmpb    $58, 2(%r12)            # ':'
    jne     .Lct_next_minute

    movl    %r10d, %eax             # 分钟的十位、个位
    xorl    %edx, %edx
    divl    %ecx                    # ecx 仍为 10
    addb    $48, %al
    movb    %dl, %r13b
    addb    $48, %r13b

    cmpb    $63, 3(%r12)
    je      .Lct_minute_tens_ok
    cmpb    %al, 3(%r12)
    jne     .Lct_next_minute
.Lct_minute_tens_ok:
    cmpb    $63, 4(%r12)
    je      .Lct_match
    cmpb    %r13b, 4(%r12)
    jne     .Lct_next_minute
.Lct_match:
    incl    %r8d
.Lct_next_minute:
    incl    %r10d
    jmp     .Lct_minute
.Lct_next_hour:
    incl    %r9d
    jmp     .Lct_hour
.Lct_done:
    movl    %r8d, %eax
    popq    %r13
    popq    %r12
    ret
    .size   countTime, .-countTime

    .section .note.GNU-stack,"",@progbits