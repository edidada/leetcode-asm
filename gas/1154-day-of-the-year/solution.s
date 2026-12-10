# LeetCode 1154. Day of the Year
# int dayOfYear(char *date)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = date（YYYY-MM-DD），返回值 eax
# 累加当月之前的天数再加日期；闰年且月份大于 2 时额外加 1

    .text
    .globl  dayOfYear
    .type   dayOfYear, @function
dayOfYear:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Ldoy_parse_year:
    movzbl  (%rdi,%rcx), %edx
    subl    $48, %edx
    imull   $10, %eax, %eax
    addl    %edx, %eax
    incl    %ecx
    cmpl    $4, %ecx
    jl      .Ldoy_parse_year
    movl    %eax, %r8d              # year
    xorl    %r9d, %r9d              # leap
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    $4, %ecx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Ldoy_parse_month
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    $100, %ecx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Ldoy_is_leap
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    $400, %ecx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Ldoy_parse_month
.Ldoy_is_leap:
    movl    $1, %r9d
.Ldoy_parse_month:
    movzbl  5(%rdi), %ecx
    subl    $48, %ecx
    imull   $10, %ecx, %ecx
    movzbl  6(%rdi), %edx
    subl    $48, %edx
    addl    %edx, %ecx              # month
    movzbl  8(%rdi), %edx
    subl    $48, %edx
    imull   $10, %edx, %edx
    movzbl  9(%rdi), %esi
    subl    $48, %esi
    addl    %esi, %edx              # day
    leaq    month_prefix(%rip), %r10
    movl    (%r10,%rcx,4), %eax
    addl    %edx, %eax
    cmpl    $2, %ecx
    jle     .Ldoy_done
    testl   %r9d, %r9d
    jz      .Ldoy_done
    incl    %eax                    # 闰年 2 月后补一天
.Ldoy_done:
    ret
    .size   dayOfYear, .-dayOfYear

    .section .rodata
    .align  4
month_prefix:
    .long   0, 0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334

    .section .note.GNU-stack,"",@progbits