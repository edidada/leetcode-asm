# LeetCode 1399. Count Largest Group
# int countLargestGroup(int n)
# 统计 1..n 每个数的数位和，按数位和分组，求元素最多的组有多少个。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  countLargestGroup
    .type   countLargestGroup, @function
countLargestGroup:
    leaq    group_counts(%rip), %r8

    xorl    %eax, %eax              # 清零计数（数位和最大 36）
.Lcg_zero:
    cmpl    $37, %eax
    jge     .Lcg_fill_init
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lcg_zero

.Lcg_fill_init:
    movl    $1, %ecx                # i = 1
.Lcg_fill:
    cmpl    %edi, %ecx
    jg      .Lcg_find_max_init
    movl    %ecx, %eax
    xorl    %r11d, %r11d            # digit sum
.Lcg_digit:
    testl   %eax, %eax
    jz      .Lcg_digit_done
    xorl    %edx, %edx
    movl    $10, %r9d
    divl    %r9d                    # eax = quotient, edx = remainder
    addl    %edx, %r11d
    jmp     .Lcg_digit
.Lcg_digit_done:
    incl    (%r8,%r11,4)
    incl    %ecx
    jmp     .Lcg_fill

.Lcg_find_max_init:
    xorl    %eax, %eax              # best size
    movl    $1, %ecx
.Lcg_find_max:
    cmpl    $37, %ecx
    jge     .Lcg_count_init
    movl    (%r8,%rcx,4), %edx
    cmpl    %eax, %edx
    jle     .Lcg_fm_next
    movl    %edx, %eax
.Lcg_fm_next:
    incl    %ecx
    jmp     .Lcg_find_max

.Lcg_count_init:
    xorl    %r11d, %r11d            # number of groups with best size
    movl    $1, %ecx
.Lcg_count:
    cmpl    $37, %ecx
    jge     .Lcg_done
    movl    (%r8,%rcx,4), %edx
    cmpl    %eax, %edx
    jne     .Lcg_c_next
    incl    %r11d
.Lcg_c_next:
    incl    %ecx
    jmp     .Lcg_count

.Lcg_done:
    movl    %r11d, %eax
    ret
    .size   countLargestGroup, .-countLargestGroup

    .bss
    .align  4
group_counts:
    .zero   160

    .section .note.GNU-stack,"",@progbits