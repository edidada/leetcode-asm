# LeetCode 8. String to Integer (atoi)
# int myAtoi(char *s)
#
# 跳过前导空格 -> 读符号 -> 逐位累加到 64 位寄存器；
# 一旦累计值超过 2^31 立即按符号钳制到 INT_MIN / INT_MAX。
#
# System V AMD64 ABI: rdi = s

    .text
    .globl myAtoi
    .type myAtoi, @function
myAtoi:
    movq    %rdi, %rsi              # 指针
.Lai_skip:
    movzbl  (%rsi), %eax
    cmpb    $32, %al
    jne     .Lai_sign
    incq    %rsi
    jmp     .Lai_skip
.Lai_sign:
    movl    $1, %r8d                # 符号
    cmpb    $45, %al
    jne     .Lai_plus
    movl    $-1, %r8d
    incq    %rsi
    jmp     .Lai_digits
.Lai_plus:
    cmpb    $43, %al
    jne     .Lai_digits
    incq    %rsi
.Lai_digits:
    xorl    %r9d, %r9d
    movl    $0x80000000, %r10d      # 2^31
.Lai_dl:
    movzbl  (%rsi), %ecx
    subl    $48, %ecx
    cmpl    $9, %ecx
    ja      .Lai_end
    imulq   $10, %r9, %r9
    movslq  %ecx, %rcx
    addq    %rcx, %r9
    incq    %rsi
    cmpq    %r10, %r9
    jbe     .Lai_dl
    cmpl    $1, %r8d
    je      .Lai_max
    movl    $-2147483648, %eax
    ret
.Lai_max:
    movl    $2147483647, %eax
    ret
.Lai_end:
    movq    %r9, %rax
    cmpl    $1, %r8d
    je      .Lai_pos
    negq    %rax                    # r9 <= 2^31，取负不会越界
    ret
.Lai_pos:
    cmpq    $2147483647, %rax
    jle     .Lai_ret
    movl    $2147483647, %eax
.Lai_ret:
    ret
    .size myAtoi, .-myAtoi

    .section .note.GNU-stack,"",@progbits
