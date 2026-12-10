# LeetCode 1694. Reformat Phone Number
# char *reformatNumber(char *number)
# 提取所有数字，然后按 3 位一组输出；最后剩余 4 位时拆成 2+2。
#
# System V AMD64 ABI: rdi = number, 返回值 rax = 结果字符串

    .text
    .globl  reformatNumber
    .type   reformatNumber, @function
reformatNumber:
    leaq    phone_digits(%rip), %r8
    xorl    %r9d, %r9d              # 数字个数
    xorl    %ecx, %ecx
.Lrn_extract:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lrn_format
    cmpb    $48, %al                # '0'
    jb      .Lrn_skip
    cmpb    $57, %al                # '9'
    ja      .Lrn_skip
    movb    %al, (%r8,%r9)
    incl    %r9d
.Lrn_skip:
    incl    %ecx
    jmp     .Lrn_extract

.Lrn_format:
    leaq    phone_result(%rip), %rsi
    xorl    %r10d, %r10d            # 输出位置
    xorl    %r11d, %r11d            # 数字下标
.Lrn_fmt_loop:
    movl    %r9d, %eax
    subl    %r11d, %eax             # 剩余数字数
    cmpl    $4, %eax
    jle     .Lrn_last_group
    movl    $3, %ecx
    call    .Lrn_copy_n
    movb    $45, (%rsi,%r10)        # '-'
    incl    %r10d
    jmp     .Lrn_fmt_loop

.Lrn_last_group:
    cmpl    $4, %eax
    je      .Lrn_four
    movl    %eax, %ecx
    call    .Lrn_copy_n
    jmp     .Lrn_terminate

.Lrn_four:
    movl    $2, %ecx
    call    .Lrn_copy_n
    movb    $45, (%rsi,%r10)
    incl    %r10d
    movl    $2, %ecx
    call    .Lrn_copy_n

.Lrn_terminate:
    movb    $0, (%rsi,%r10)
    movq    %rsi, %rax
    ret
    .size   reformatNumber, .-reformatNumber

# 复制 ecx 个数字，自动推进 r10 / r11
.Lrn_copy_n:
    testl   %ecx, %ecx
    jz      .Lrn_copy_done
.Lrn_copy_loop:
    movb    (%r8,%r11), %dl
    movb    %dl, (%rsi,%r10)
    incl    %r11d
    incl    %r10d
    decl    %ecx
    jnz     .Lrn_copy_loop
.Lrn_copy_done:
    ret

    .bss
phone_digits:
    .zero   256
phone_result:
    .zero   256

    .section .note.GNU-stack,"",@progbits