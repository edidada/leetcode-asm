# LeetCode 2384. Largest Palindromic Number
# char *largestPalindromic(char *num)
# 统计每个数字出现次数。从 9 到 0 取成对的数字构成回文串的左半部分，
# 并记录最大的、出现奇数次的数字作为中间字符。
# 注意左半部分不能以 0 开头：当左半部分为空时跳过数字 0。
#
# System V AMD64 ABI: rdi = num, 返回值 rax = 静态缓冲区

    .text
    .globl  largestPalindromic
    .type   largestPalindromic, @function
largestPalindromic:
    pushq   %r12
    pushq   %r13
    leaq    lp_cnt(%rip), %r8
    xorl    %ecx, %ecx
.Llp_zero:
    cmpl    $10, %ecx
    jge     .Llp_zero_done
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Llp_zero
.Llp_zero_done:
    xorl    %ecx, %ecx
.Llp_count:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Llp_count_done
    subl    $48, %eax               # '0'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Llp_count
.Llp_count_done:
    leaq    lp_buf(%rip), %r9
    xorl    %r11d, %r11d            # half length
    movl    $-1, %r12d              # middle digit
    movl    $9, %ecx
.Llp_pairs:
    cmpl    $0, %ecx
    jl      .Llp_pairs_done
    movl    (%r8,%rcx,4), %eax
    testl   $1, %eax
    jz      .Llp_no_mid
    cmpl    $-1, %r12d
    jne     .Llp_no_mid
    movl    %ecx, %r12d
.Llp_no_mid:
    shrl    $1, %eax                # 对数
    testl   %eax, %eax
    jz      .Llp_next_d
    cmpl    $0, %ecx
    jne     .Llp_emit
    testl   %r11d, %r11d            # 左半部分不能以 0 开头
    jz      .Llp_next_d
.Llp_emit:
    movl    %eax, %edx
.Llp_write:
    testl   %edx, %edx
    jz      .Llp_next_d
    movl    %ecx, %eax
    addl    $48, %eax               # '0'
    movb    %al, (%r9,%r11)
    incl    %r11d
    decl    %edx
    jmp     .Llp_write
.Llp_next_d:
    decl    %ecx
    jmp     .Llp_pairs
.Llp_pairs_done:
    testl   %r11d, %r11d
    jnz     .Llp_build
    cmpl    $-1, %r12d
    je      .Llp_only_zero
    movl    %r12d, %eax
    addl    $48, %eax
    movb    %al, (%r9)
    movb    $0, 1(%r9)
    jmp     .Llp_ret
.Llp_only_zero:
    movb    $48, (%r9)              # '0'
    movb    $0, 1(%r9)
    jmp     .Llp_ret
.Llp_build:
    movl    %r11d, %r13d            # 记住左半长度
    cmpl    $-1, %r12d
    je      .Llp_mirror
    movl    %r12d, %eax
    addl    $48, %eax
    movb    %al, (%r9,%r11)
    incl    %r11d
.Llp_mirror:
    decl    %r13d
.Llp_mloop:
    cmpl    $0, %r13d
    jl      .Llp_finish
    movzbl  (%r9,%r13), %eax
    movb    %al, (%r9,%r11)
    incl    %r11d
    decl    %r13d
    jmp     .Llp_mloop
.Llp_finish:
    movb    $0, (%r9,%r11)
.Llp_ret:
    leaq    lp_buf(%rip), %rax
    popq    %r13
    popq    %r12
    ret
    .size   largestPalindromic, .-largestPalindromic

    .bss
    .align  4
lp_cnt:
    .zero   40
lp_buf:
    .zero   100002

    .section .note.GNU-stack,"",@progbits