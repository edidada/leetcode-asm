# LeetCode 2224. Minimum Number of Operations to Convert Time
# int convertTime(char *current, char *correct)
# 把两个时间都换算成分钟，差值用 60/15/5/1 贪心分解。
#
# System V AMD64 ABI: rdi = current, rsi = correct, 返回值 eax

    .text
    .globl  convertTime
    .type   convertTime, @function
convertTime:
    movzbl  (%rdi), %eax
    subl    $48, %eax
    imull   $10, %eax
    movzbl  1(%rdi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
    imull   $60, %eax
    movzbl  3(%rdi), %ecx
    subl    $48, %ecx
    imull   $10, %ecx
    movzbl  4(%rdi), %edx
    subl    $48, %edx
    addl    %edx, %ecx
    addl    %ecx, %eax
    movl    %eax, %r8d              # current 的分钟数
    movzbl  (%rsi), %eax
    subl    $48, %eax
    imull   $10, %eax
    movzbl  1(%rsi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
    imull   $60, %eax
    movzbl  3(%rsi), %ecx
    subl    $48, %ecx
    imull   $10, %ecx
    movzbl  4(%rsi), %edx
    subl    $48, %edx
    addl    %edx, %ecx
    addl    %ecx, %eax
    subl    %r8d, %eax              # 分钟差

    xorl    %r9d, %r9d
    xorl    %edx, %edx
    movl    $60, %ecx
    divl    %ecx
    addl    %eax, %r9d
    movl    %edx, %eax
    xorl    %edx, %edx
    movl    $15, %ecx
    divl    %ecx
    addl    %eax, %r9d
    movl    %edx, %eax
    xorl    %edx, %edx
    movl    $5, %ecx
    divl    %ecx
    addl    %eax, %r9d
    addl    %edx, %r9d
    movl    %r9d, %eax
    ret
    .size   convertTime, .-convertTime

    .section .note.GNU-stack,"",@progbits