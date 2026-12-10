# LeetCode 1360. Number of Days Between Two Dates
# int daysBetweenDates(char *date1, char *date2)
# 解析 YYYY-MM-DD，把日期换算成从公元 1 年 1 月 1 日起的天数，再相减取绝对值。
#
# System V AMD64 ABI: rdi = date1, rsi = date2, 返回值 eax

    .text
    .globl  daysBetweenDates
    .type   daysBetweenDates, @function
daysBetweenDates:
    pushq   %rbx
    pushq   %r12
    movq    %rsi, %rbx              # 保存 date2
    call    .Ldate_to_day
    movl    %eax, %r12d
    movq    %rbx, %rdi
    call    .Ldate_to_day
    subl    %r12d, %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # 取绝对值
    popq    %r12
    popq    %rbx
    ret
    .size   daysBetweenDates, .-daysBetweenDates

# 把 "YYYY-MM-DD" 转换成天数（公元 1 年 1 月 1 日为第 1 天）
# 输入: rdi = 日期字符串；输出: eax
.Ldate_to_day:
    xorl    %r10d, %r10d
    xorl    %ecx, %ecx
.Ldd_parse_year:
    movzbl  (%rdi,%rcx), %eax
    subl    $48, %eax
    imull   $10, %r10d, %r10d
    addl    %eax, %r10d
    incl    %ecx
    cmpl    $4, %ecx
    jl      .Ldd_parse_year         # r10d = year

    movzbl  5(%rdi), %eax
    subl    $48, %eax
    imull   $10, %eax, %eax
    movzbl  6(%rdi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
    movl    %eax, %r8d              # month

    movzbl  8(%rdi), %eax
    subl    $48, %eax
    imull   $10, %eax, %eax
    movzbl  9(%rdi), %ecx
    subl    $48, %ecx
    addl    %ecx, %eax
    movl    %eax, %r11d             # day

    movl    %r10d, %eax
    decl    %eax                    # year - 1
    imull   $365, %eax, %r9d
    movl    %eax, %esi
    xorl    %edx, %edx
    movl    $4, %ecx
    divl    %ecx
    addl    %eax, %r9d
    movl    %esi, %eax
    xorl    %edx, %edx
    movl    $100, %ecx
    divl    %ecx
    subl    %eax, %r9d
    movl    %esi, %eax
    xorl    %edx, %edx
    movl    $400, %ecx
    divl    %ecx
    addl    %eax, %r9d              # 之前整年的天数

    leaq    month_prefix(%rip), %rdx
    movl    %r8d, %ecx
    movl    (%rdx,%rcx,4), %eax
    addl    %eax, %r9d              # 当月之前的天数

    cmpl    $2, %r8d
    jle     .Ldd_add_day
    movl    %r10d, %eax
    testl   $3, %eax
    jnz     .Ldd_add_day
    xorl    %edx, %edx
    movl    $400, %ecx
    divl    %ecx
    testl   %edx, %edx
    jz      .Ldd_leap
    movl    %r10d, %eax
    xorl    %edx, %edx
    movl    $100, %ecx
    divl    %ecx
    testl   %edx, %edx
    jz      .Ldd_add_day
.Ldd_leap:
    incl    %r9d                    # 闰年 3 月以后补一天

.Ldd_add_day:
    addl    %r11d, %r9d
    movl    %r9d, %eax
    ret

    .section .rodata
    .align  4
month_prefix:
    .long   0, 0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 304, 334

    .section .note.GNU-stack,"",@progbits