# LeetCode 1904. The Number of Full Rounds You Have Played
# int numberOfRounds(char *loginTime, char *logoutTime)
# 把时间解析成分钟。若登出时间早于登录时间则加一天。
# 登录时间向上取整到 15 分钟，登出时间向下取整到 15 分钟，
# 两者之差除以 15 即完整回合数。
#
# System V AMD64 ABI: rdi = loginTime, rsi = logoutTime, 返回值 eax

    .text
    .globl  numberOfRounds
    .type   numberOfRounds, @function
numberOfRounds:
    # 解析登录时间
    movzbl  (%rdi), %eax
    subl    $48, %eax
    imull   $10, %eax, %eax
    movzbl  1(%rdi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
    imull   $60, %eax, %eax
    movzbl  3(%rdi), %ecx
    subl    $48, %ecx
    imull   $10, %ecx, %ecx
    movzbl  4(%rdi), %edx
    subl    $48, %edx
    addl    %edx, %ecx
    addl    %ecx, %eax
    movl    %eax, %r8d              # login 分钟数

    # 解析登出时间
    movzbl  (%rsi), %eax
    subl    $48, %eax
    imull   $10, %eax, %eax
    movzbl  1(%rsi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
    imull   $60, %eax, %eax
    movzbl  3(%rsi), %ecx
    subl    $48, %ecx
    imull   $10, %ecx, %ecx
    movzbl  4(%rsi), %edx
    subl    $48, %edx
    addl    %edx, %ecx
    addl    %ecx, %eax
    movl    %eax, %r9d              # logout 分钟数

    cmpl    %r8d, %r9d
    jge     .Lnr_no_day
    addl    $1440, %r9d
.Lnr_no_day:
    movl    $15, %ecx

    # login 向上取整
    leal    14(%r8), %eax
    xorl    %edx, %edx
    divl    %ecx
    imull   $15, %eax, %eax
    movl    %eax, %r8d

    # logout 向下取整
    movl    %r9d, %eax
    xorl    %edx, %edx
    divl    %ecx
    imull   $15, %eax, %eax
    movl    %eax, %r9d

    subl    %r8d, %r9d
    jle     .Lnr_zero
    movl    %r9d, %eax
    xorl    %edx, %edx
    divl    %ecx
    ret
.Lnr_zero:
    xorl    %eax, %eax
    ret
    .size   numberOfRounds, .-numberOfRounds

    .section .note.GNU-stack,"",@progbits