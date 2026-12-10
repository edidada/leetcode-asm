# LeetCode 1794. Count Pairs of Equal Substrings With Minimum Difference
# int countQuadruples(char *firstString, char *secondString)
# 要最小化 j - a，等价子串取长度 1 最优。对每个字符 c：
#   j 取 c 在 firstString 中第一次出现的位置；
#   a 取 c 在 secondString 中最后一次出现的位置。
# 在所有两串都出现的字符中找最小的 j - a，并统计达到该最小值的字符个数。
#
# System V AMD64 ABI: rdi = firstString, rsi = secondString, 返回值 eax

    .text
    .globl  countQuadruples
    .type   countQuadruples, @function
countQuadruples:
    leaq    quad_first(%rip), %r8
    leaq    quad_last(%rip), %r9
    xorl    %ecx, %ecx
.Lcq_init:
    cmpl    $26, %ecx
    jge     .Lcq_scan1_init
    movl    $0x7fffffff, (%r8,%rcx,4)
    movl    $-1, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lcq_init

.Lcq_scan1_init:
    xorl    %ecx, %ecx
.Lcq_scan1:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lcq_scan2_init
    subl    $97, %eax               # 'a'
    cmpl    $0x7fffffff, (%r8,%rax,4)
    jne     .Lcq_scan1_next
    movl    %ecx, (%r8,%rax,4)
.Lcq_scan1_next:
    incl    %ecx
    jmp     .Lcq_scan1

.Lcq_scan2_init:
    xorl    %ecx, %ecx
.Lcq_scan2:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Lcq_count_init
    subl    $97, %eax
    movl    %ecx, (%r9,%rax,4)
    incl    %ecx
    jmp     .Lcq_scan2

.Lcq_count_init:
    movl    $0x7fffffff, %r10d      # 最小差值
    xorl    %r11d, %r11d            # 个数
    xorl    %ecx, %ecx
.Lcq_count:
    cmpl    $26, %ecx
    jge     .Lcq_done
    movl    (%r8,%rcx,4), %eax
    cmpl    $0x7fffffff, %eax
    je      .Lcq_count_next
    movl    (%r9,%rcx,4), %edx
    testl   %edx, %edx
    js      .Lcq_count_next
    subl    %edx, %eax
    cmpl    %r10d, %eax
    jg      .Lcq_count_next
    jl      .Lcq_new_min
    incl    %r11d
    jmp     .Lcq_count_next
.Lcq_new_min:
    movl    %eax, %r10d
    movl    $1, %r11d
.Lcq_count_next:
    incl    %ecx
    jmp     .Lcq_count

.Lcq_done:
    movl    %r11d, %eax
    ret
    .size   countQuadruples, .-countQuadruples

    .bss
    .align  4
quad_first:
    .zero   104
    .align  4
quad_last:
    .zero   104

    .section .note.GNU-stack,"",@progbits