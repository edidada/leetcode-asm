# LeetCode 1507. Reformat Date
# char *reformatDate(char *date)
# 解析 “日 月 年” 格式，输出 “YYYY-MM-DD”。
#
# System V AMD64 ABI: rdi = date, 返回值 rax = 结果字符串

    .text
    .globl  reformatDate
    .type   reformatDate, @function
reformatDate:
    leaq    reformat_date_buffer(%rip), %rsi

    # 解析日
    xorl    %r8d, %r8d
    xorl    %ecx, %ecx
.Lrd_parse_day:
    movzbl  (%rdi,%rcx), %eax
    subl    $48, %eax
    cmpl    $9, %eax
    ja      .Lrd_day_done
    imull   $10, %r8d, %r8d
    addl    %eax, %r8d
    incl    %ecx
    jmp     .Lrd_parse_day
.Lrd_day_done:
    # 找到第一个空格，月份紧随其后
.Lrd_skip_to_month:
    cmpb    $32, (%rdi,%rcx)
    je      .Lrd_month_start
    incl    %ecx
    jmp     .Lrd_skip_to_month
.Lrd_month_start:
    incl    %ecx
    leaq    month_names(%rip), %r9
    xorl    %r10d, %r10d
.Lrd_month_loop:
    movl    %r10d, %eax
    shll    $2, %eax
    movzbl  (%r9,%rax), %edx
    cmpb    (%rdi,%rcx), %dl
    jne     .Lrd_month_next
    movzbl  1(%r9,%rax), %edx
    cmpb    1(%rdi,%rcx), %dl
    jne     .Lrd_month_next
    movzbl  2(%r9,%rax), %edx
    cmpb    2(%rdi,%rcx), %dl
    jne     .Lrd_month_next
    jmp     .Lrd_month_found
.Lrd_month_next:
    incl    %r10d
    cmpl    $12, %r10d
    jl      .Lrd_month_loop
    xorl    %r10d, %r10d            # 理论上不会到这里
.Lrd_month_found:
    incl    %r10d                   # 1..12

    # 跳到年份
    addl    $3, %ecx
    cmpb    $32, (%rdi,%rcx)
    jne     .Lrd_year_start
    incl    %ecx
.Lrd_year_start:
    xorl    %r11d, %r11d
    movl    $4, %edx
.Lrd_parse_year:
    movzbl  (%rdi,%rcx), %eax
    subl    $48, %eax
    imull   $10, %r11d, %r11d
    addl    %eax, %r11d
    incl    %ecx
    decl    %edx
    jnz     .Lrd_parse_year

    # 写年份
    movl    %r11d, %eax
    xorl    %edx, %edx
    movl    $1000, %ecx
    divl    %ecx
    addb    $48, %al
    movb    %al, (%rsi)
    movl    %edx, %eax
    xorl    %edx, %edx
    movl    $100, %ecx
    divl    %ecx
    addb    $48, %al
    movb    %al, 1(%rsi)
    movl    %edx, %eax
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    addb    $48, %al
    movb    %al, 2(%rsi)
    addb    $48, %dl
    movb    %dl, 3(%rsi)

    movb    $45, 4(%rsi)            # '-'

    # 写月份
    movl    %r10d, %eax
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    addb    $48, %al
    movb    %al, 5(%rsi)
    addb    $48, %dl
    movb    %dl, 6(%rsi)

    movb    $45, 7(%rsi)

    # 写日
    movl    %r8d, %eax
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    addb    $48, %al
    movb    %al, 8(%rsi)
    addb    $48, %dl
    movb    %dl, 9(%rsi)

    movb    $0, 10(%rsi)
    movq    %rsi, %rax
    ret
    .size   reformatDate, .-reformatDate

    .section .rodata
month_names:
    .asciz  "Jan"
    .asciz  "Feb"
    .asciz  "Mar"
    .asciz  "Apr"
    .asciz  "May"
    .asciz  "Jun"
    .asciz  "Jul"
    .asciz  "Aug"
    .asciz  "Sep"
    .asciz  "Oct"
    .asciz  "Nov"
    .asciz  "Dec"

    .bss
reformat_date_buffer:
    .zero   16

    .section .note.GNU-stack,"",@progbits