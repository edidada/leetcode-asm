# LeetCode 1374. Generate a String With Characters That Have Odd Counts
# char *generateTheString(int n)
# 先写入 n-1 个 'a'；n 为偶数时末位写 'b'，否则再写一个 'a'。
#
# System V AMD64 ABI: edi = n, 返回值 rax = 字符串指针

    .text
    .globl  generateTheString
    .type   generateTheString, @function
generateTheString:
    leaq    odd_string_buffer(%rip), %r8
    leal    -1(%rdi), %ecx          # n - 1
    xorl    %edx, %edx              # index

.Lgs_fill:
    cmpl    %ecx, %edx
    jge     .Lgs_last
    movb    $97, (%r8,%rdx)         # 'a'
    incl    %edx
    jmp     .Lgs_fill

.Lgs_last:
    testl   $1, %edi
    jz      .Lgs_even
    movb    $97, (%r8,%rdx)         # odd: n 个 'a'
    jmp     .Lgs_term
.Lgs_even:
    movb    $98, (%r8,%rdx)         # even: (n-1) 个 'a' + 'b'

.Lgs_term:
    incl    %edx
    movb    $0, (%r8,%rdx)
    movq    %r8, %rax
    ret
    .size   generateTheString, .-generateTheString

    .bss
odd_string_buffer:
    .zero   512

    .section .note.GNU-stack,"",@progbits