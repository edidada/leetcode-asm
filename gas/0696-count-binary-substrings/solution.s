# LeetCode 696. Count Binary Substrings
# int countBinarySubstrings(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 eax
# 统计相邻 0/1 分组长度，每组与前一组的较小值贡献子串数

    .text
    .globl  countBinarySubstrings
    .type   countBinarySubstrings, @function
countBinarySubstrings:
    xorl    %r9d, %r9d
.Lcbs_find_end:
    cmpb    $0, (%rdi,%r9)
    je      .Lcbs_have_length
    incl    %r9d
    jmp     .Lcbs_find_end
.Lcbs_have_length:
    testl   %r9d, %r9d
    jz      .Lcbs_zero
    xorl    %eax, %eax              # 答案
    xorl    %edx, %edx              # 上一组长度
    movl    $1, %r8d                # 当前组长度
    movl    $1, %ecx                # 下标
.Lcbs_loop:
    cmpl    %r9d, %ecx
    jge     .Lcbs_finish
    movb    (%rdi,%rcx), %r10b
    cmpb    -1(%rdi,%rcx), %r10b
    jne     .Lcbs_switch
    incl    %r8d
    jmp     .Lcbs_next
.Lcbs_switch:
    movl    %edx, %r10d
    cmpl    %r8d, %r10d
    cmovg   %r8d, %r10d
    addl    %r10d, %eax
    movl    %r8d, %edx
    movl    $1, %r8d
.Lcbs_next:
    incl    %ecx
    jmp     .Lcbs_loop
.Lcbs_finish:
    movl    %edx, %r10d
    cmpl    %r8d, %r10d
    cmovg   %r8d, %r10d
    addl    %r10d, %eax
    ret
.Lcbs_zero:
    xorl    %eax, %eax
    ret
    .size   countBinarySubstrings, .-countBinarySubstrings

    .section .note.GNU-stack,"",@progbits