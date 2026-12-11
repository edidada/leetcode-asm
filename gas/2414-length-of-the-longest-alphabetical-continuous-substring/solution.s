# LeetCode 2414. Length of the Longest Alphabetical Continuous Substring
# int longestContinuousSubstring(char *s)
# 扫描字符串，若当前字符正好是前一个字符加一，则当前长度加一，否则重置。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  longestContinuousSubstring
    .type   longestContinuousSubstring, @function
longestContinuousSubstring:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Llc_empty

    movl    $1, %r8d                # 最优长度
    movl    $1, %r9d                # 当前长度
    movl    $1, %r10d               # 下标
.Llc_loop:
    movzbl  (%rdi,%r10), %eax
    testb   %al, %al
    jz      .Llc_done
    movzbl  -1(%rdi,%r10), %ecx
    incl    %ecx
    cmpl    %ecx, %eax
    jne     .Llc_reset
    incl    %r9d
    jmp     .Llc_check
.Llc_reset:
    movl    $1, %r9d
.Llc_check:
    cmpl    %r8d, %r9d
    jle     .Llc_next
    movl    %r9d, %r8d
.Llc_next:
    incl    %r10d
    jmp     .Llc_loop
.Llc_done:
    movl    %r8d, %eax
    ret
.Llc_empty:
    xorl    %eax, %eax
    ret
    .size   longestContinuousSubstring, .-longestContinuousSubstring

    .section .note.GNU-stack,"",@progbits