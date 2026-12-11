# LeetCode 2743. Count Substrings Without Repeating Character
# int numberOfSpecialSubstrings(char *s)
# 滑动窗口：记录每个字符上一次出现的位置，窗口左端只能右移。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  numberOfSpecialSubstrings
    .type   numberOfSpecialSubstrings, @function
numberOfSpecialSubstrings:
    leaq    sub_last_pos(%rip), %r8
    xorl    %ecx, %ecx
.Lnss_zero:
    cmpl    $128, %ecx
    jge     .Lnss_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lnss_zero

.Lnss_init:
    xorl    %eax, %eax              # 答案
    xorl    %ecx, %ecx              # left
    xorl    %edx, %edx              # right
.Lnss_loop:
    movzbl  (%rdi,%rdx), %r9d
    movl    (%r8,%r9,4), %r10d      # 上一次出现位置 + 1
    cmpl    %ecx, %r10d
    jle     .Lnss_no_shift
    movl    %r10d, %ecx             # left = max(left, last + 1)
.Lnss_no_shift:
    movl    %edx, %r11d
    subl    %ecx, %r11d
    incl    %r11d
    addl    %r11d, %eax             # 以 right 结尾的合法子串数
    leal    1(%rdx), %r10d
    movl    %r10d, (%r8,%r9,4)
    incl    %edx
    cmpb    $0, (%rdi,%rdx)
    jne     .Lnss_loop
    ret
    .size   numberOfSpecialSubstrings, .-numberOfSpecialSubstrings

    .bss
    .align  4
sub_last_pos:
    .zero   512

    .section .note.GNU-stack,"",@progbits