# LeetCode 165. Compare Version Numbers
# int compareVersion(char *version1, char *version2)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 逐段解析数字（忽略前导零），逐段比较，缺段按 0 处理。

    .text
    .globl  compareVersion
    .type   compareVersion, @function
compareVersion:
.Lcv_loop:
    xorl    %r8d, %r8d
.Lcv_n1:
    movzbl  (%rdi), %ecx
    cmpl    $48, %ecx
    jb      .Lcv_n1d
    cmpl    $57, %ecx
    ja      .Lcv_n1d
    imull   $10, %r8d, %r8d
    subl    $48, %ecx
    addl    %ecx, %r8d
    incq    %rdi
    jmp     .Lcv_n1
.Lcv_n1d:
    cmpb    $46, (%rdi)
    jne     .Lcv_n1e
    incq    %rdi
.Lcv_n1e:
    xorl    %r9d, %r9d
.Lcv_n2:
    movzbl  (%rsi), %ecx
    cmpl    $48, %ecx
    jb      .Lcv_n2d
    cmpl    $57, %ecx
    ja      .Lcv_n2d
    imull   $10, %r9d, %r9d
    subl    $48, %ecx
    addl    %ecx, %r9d
    incq    %rsi
    jmp     .Lcv_n2
.Lcv_n2d:
    cmpb    $46, (%rsi)
    jne     .Lcv_n2e
    incq    %rsi
.Lcv_n2e:
    cmpl    %r9d, %r8d
    jl      .Lcv_less
    jg      .Lcv_more
    cmpb    $0, (%rdi)
    jne     .Lcv_loop
    cmpb    $0, (%rsi)
    jne     .Lcv_loop
    xorl    %eax, %eax
    ret
.Lcv_less:
    movl    $-1, %eax
    ret
.Lcv_more:
    movl    $1, %eax
    ret
    .size   compareVersion, .-compareVersion

    .section .note.GNU-stack,"",@progbits