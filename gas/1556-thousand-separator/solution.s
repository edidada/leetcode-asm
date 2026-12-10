# LeetCode 1556. Thousand Separator
# char *thousandSeparator(int n)
# 逐位取出十进制数字，从高位到低位每三位插入一个点号。
#
# System V AMD64 ABI: edi = n, 返回值 rax = 结果字符串

    .text
    .globl  thousandSeparator
    .type   thousandSeparator, @function
thousandSeparator:
    leaq    thousand_buffer(%rip), %rsi
    movl    %edi, %eax
    testl   %eax, %eax
    jnz     .Lts_extract
    movb    $48, (%rsi)             # '0'
    movb    $0, 1(%rsi)
    movq    %rsi, %rax
    ret

.Lts_extract:
    subq    $16, %rsp
    xorl    %ecx, %ecx              # 位数
    movl    $10, %r8d
.Lts_ex_loop:
    xorl    %edx, %edx
    divl    %r8d
    addb    $48, %dl
    movb    %dl, (%rsp,%rcx)        # 低位在前
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lts_ex_loop

    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $3, %r8d
    divl    %r8d
    movl    %edx, %r10d             # 第一组的大小
    testl   %r10d, %r10d
    jnz     .Lts_have_first
    movl    $3, %r10d
.Lts_have_first:
    movl    %ecx, %r11d
    decl    %r11d                   # 从最高位开始
    xorl    %r9d, %r9d              # 输出位置
    xorl    %r8d, %r8d              # 当前组已写数字数
.Lts_group_loop:
    cmpl    %r10d, %r8d
    jne     .Lts_write_digit
    movb    $46, (%rsi,%r9)         # '.'
    incl    %r9d
    movl    $3, %r10d
    xorl    %r8d, %r8d
.Lts_write_digit:
    movb    (%rsp,%r11), %al
    movb    %al, (%rsi,%r9)
    incl    %r9d
    decl    %r11d
    incl    %r8d
    testl   %r11d, %r11d
    jns     .Lts_group_loop

    movb    $0, (%rsi,%r9)
    movq    %rsi, %rax
    addq    $16, %rsp
    ret
    .size   thousandSeparator, .-thousandSeparator

    .bss
thousand_buffer:
    .zero   20

    .section .note.GNU-stack,"",@progbits