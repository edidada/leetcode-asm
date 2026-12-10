# LeetCode 1071. Greatest Common Divisor of Strings
# char *gcdOfStrings(char *str1, char *str2)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = str1, rsi = str2, 返回值 rax
# str1+str2 与 str2+str1 必须相等，答案为 str1 前 gcd(len1, len2) 个字符

    .text
    .globl  gcdOfStrings
    .type   gcdOfStrings, @function
gcdOfStrings:
    xorl    %eax, %eax
.Lgs_la:
    cmpb    $0, (%rdi,%rax)
    je      .Lgs_la_done
    incl    %eax
    jmp     .Lgs_la
.Lgs_la_done:
    movl    %eax, %r8d              # len1
    xorl    %eax, %eax
.Lgs_lb:
    cmpb    $0, (%rsi,%rax)
    je      .Lgs_lb_done
    incl    %eax
    jmp     .Lgs_lb
.Lgs_lb_done:
    movl    %eax, %r9d              # len2
    movl    %r8d, %r10d
    addl    %r9d, %r10d             # 总长度
    xorl    %ecx, %ecx
.Lgs_cmp:
    cmpl    %r10d, %ecx
    jge     .Lgs_gcd_setup
    cmpl    %r8d, %ecx
    jl      .Lgs_a_in
    movl    %ecx, %edx
    subl    %r8d, %edx
    movb    (%rsi,%rdx), %al        # str2+str1
    jmp     .Lgs_ca_done
.Lgs_a_in:
    movb    (%rdi,%rcx), %al        # str1+str2
.Lgs_ca_done:
    cmpl    %r9d, %ecx
    jl      .Lgs_b_in
    movl    %ecx, %edx
    subl    %r9d, %edx
    movb    (%rdi,%rdx), %r11b
    jmp     .Lgs_cb_done
.Lgs_b_in:
    movb    (%rsi,%rcx), %r11b
.Lgs_cb_done:
    cmpb    %r11b, %al
    jne     .Lgs_empty
    incl    %ecx
    jmp     .Lgs_cmp
.Lgs_gcd_setup:
    movl    %r8d, %eax
    movl    %r9d, %ecx
.Lgs_euclid:
    testl   %ecx, %ecx
    jz      .Lgs_copy
    xorl    %edx, %edx
    divl    %ecx
    movl    %ecx, %eax
    movl    %edx, %ecx
    jmp     .Lgs_euclid
.Lgs_copy:
    movl    %eax, %r10d             # gcd
    leaq    gcd_str_buf(%rip), %r8
    xorl    %ecx, %ecx
.Lgs_cp:
    cmpl    %r10d, %ecx
    jge     .Lgs_term
    movb    (%rdi,%rcx), %al
    movb    %al, (%r8,%rcx)
    incl    %ecx
    jmp     .Lgs_cp
.Lgs_term:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
.Lgs_empty:
    leaq    gcd_str_buf(%rip), %r8
    movb    $0, (%r8)
    movq    %r8, %rax
    ret
    .size   gcdOfStrings, .-gcdOfStrings

    .bss
gcd_str_buf:
    .zero   1002

    .section .note.GNU-stack,"",@progbits