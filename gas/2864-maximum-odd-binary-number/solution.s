# LeetCode 2864. Maximum Odd Binary Number
# char *maximumOddBinaryNumber(char *s)
# 奇数的最低位必须是 1。把除一个 1 以外的所有 1 放在最前面，接着放所有 0，
# 最后放一个 1，即可得到最大的奇数二进制串。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区指针

    .text
    .globl  maximumOddBinaryNumber
    .type   maximumOddBinaryNumber, @function
maximumOddBinaryNumber:
    leaq    max_odd_binary_buffer(%rip), %r8
    xorl    %ecx, %ecx              # ones
    xorl    %edx, %edx              # length
.Lmob_count:
    movzbl  (%rdi,%rdx), %eax
    testb   %al, %al
    jz      .Lmob_counted
    cmpb    $49, %al                # '1'
    jne     .Lmob_count_next
    incl    %ecx
.Lmob_count_next:
    incl    %edx
    jmp     .Lmob_count

.Lmob_counted:
    subl    %ecx, %edx              # edx = zeros
    leal    -1(%rcx), %r9d          # 保留一个 1 放末尾
    xorl    %eax, %eax              # 写指针

.Lmob_write_ones:
    cmpl    %r9d, %eax
    jge     .Lmob_write_zeros
    movb    $49, (%r8,%rax)
    incl    %eax
    jmp     .Lmob_write_ones

.Lmob_write_zeros:
    testl   %edx, %edx
    jz      .Lmob_write_last
    movb    $48, (%r8,%rax)
    incl    %eax
    decl    %edx
    jmp     .Lmob_write_zeros

.Lmob_write_last:
    movb    $49, (%r8,%rax)
    incl    %eax
    movb    $0, (%r8,%rax)
    movq    %r8, %rax
    ret
    .size   maximumOddBinaryNumber, .-maximumOddBinaryNumber

    .bss
    .align  1
max_odd_binary_buffer:
    .zero   512

    .section .note.GNU-stack,"",@progbits