# LeetCode 1417. Reformat The String
# char *reformat(char *s)
# 统计字母和数字数量，相差超过 1 时无法交替排列，返回空串；
# 否则按“多者在前”的规则交替写入字母与数字。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 结果字符串

    .text
    .globl  reformat
    .type   reformat, @function
reformat:
    leaq    reformat_buffer(%rip), %rsi
    xorl    %r8d, %r8d              # 字母数
    xorl    %r9d, %r9d              # 数字数
    xorl    %ecx, %ecx
.Lrf_count:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lrf_decide
    cmpb    $48, %al                # '0'
    jb      .Lrf_letter_check
    cmpb    $57, %al                # '9'
    jbe     .Lrf_count_digit
.Lrf_letter_check:
    cmpb    $65, %al                # 'A'
    jb      .Lrf_count_next
    cmpb    $90, %al                # 'Z'
    jbe     .Lrf_count_letter
    cmpb    $97, %al                # 'a'
    jb      .Lrf_count_next
    cmpb    $122, %al               # 'z'
    ja      .Lrf_count_next
.Lrf_count_letter:
    incl    %r8d
    jmp     .Lrf_count_next
.Lrf_count_digit:
    incl    %r9d
.Lrf_count_next:
    incl    %ecx
    jmp     .Lrf_count

.Lrf_decide:
    movl    %r8d, %eax
    subl    %r9d, %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # |字母数 - 数字数|
    cmpl    $1, %eax
    jg      .Lrf_empty
    cmpl    %r9d, %r8d
    jl      .Lrf_digit_first

    # 字母在前：字母放偶数位，数字放奇数位
    xorl    %ecx, %ecx              # 字母序号
    xorl    %edx, %edx              # 数字序号
    xorl    %r10d, %r10d            # 扫描位置
    xorl    %r11d, %r11d            # 输出长度
.Lrf_letter_first:
    movzbl  (%rdi,%r10), %eax
    testb   %al, %al
    jz      .Lrf_terminate
    incl    %r10d
    cmpb    $48, %al
    jb      .Lrf_lf_letter_check
    cmpb    $57, %al
    jbe     .Lrf_lf_digit
.Lrf_lf_letter_check:
    cmpb    $65, %al
    jb      .Lrf_letter_first
    cmpb    $90, %al
    jbe     .Lrf_lf_letter
    cmpb    $97, %al
    jb      .Lrf_letter_first
    cmpb    $122, %al
    ja      .Lrf_letter_first
.Lrf_lf_letter:
    movl    %eax, %r8d
    movl    %ecx, %eax
    shll    $1, %eax
    movb    %r8b, (%rsi,%rax)
    incl    %ecx
    incl    %r11d
    jmp     .Lrf_letter_first
.Lrf_lf_digit:
    movl    %eax, %r8d
    movl    %edx, %eax
    shll    $1, %eax
    incl    %eax
    movb    %r8b, (%rsi,%rax)
    incl    %edx
    incl    %r11d
    jmp     .Lrf_letter_first

    # 数字在前：数字放偶数位，字母放奇数位
.Lrf_digit_first:
    xorl    %ecx, %ecx              # 字母序号
    xorl    %edx, %edx              # 数字序号
    xorl    %r10d, %r10d
    xorl    %r11d, %r11d
.Lrf_digit_first_loop:
    movzbl  (%rdi,%r10), %eax
    testb   %al, %al
    jz      .Lrf_terminate
    incl    %r10d
    cmpb    $48, %al
    jb      .Lrf_df_letter_check
    cmpb    $57, %al
    jbe     .Lrf_df_digit
.Lrf_df_letter_check:
    cmpb    $65, %al
    jb      .Lrf_digit_first_loop
    cmpb    $90, %al
    jbe     .Lrf_df_letter
    cmpb    $97, %al
    jb      .Lrf_digit_first_loop
    cmpb    $122, %al
    ja      .Lrf_digit_first_loop
.Lrf_df_letter:
    movl    %eax, %r8d
    movl    %ecx, %eax
    shll    $1, %eax
    incl    %eax
    movb    %r8b, (%rsi,%rax)
    incl    %ecx
    incl    %r11d
    jmp     .Lrf_digit_first_loop
.Lrf_df_digit:
    movl    %eax, %r8d
    movl    %edx, %eax
    shll    $1, %eax
    movb    %r8b, (%rsi,%rax)
    incl    %edx
    incl    %r11d
    jmp     .Lrf_digit_first_loop

.Lrf_terminate:
    movb    $0, (%rsi,%r11)
    movq    %rsi, %rax
    ret
.Lrf_empty:
    movb    $0, (%rsi)
    movq    %rsi, %rax
    ret
    .size   reformat, .-reformat

    .bss
reformat_buffer:
    .zero   1024

    .section .note.GNU-stack,"",@progbits