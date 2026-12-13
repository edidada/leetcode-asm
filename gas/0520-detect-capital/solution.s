# LeetCode 520. Detect Capital
# bool detectCapitalUse(char *word)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 统计大写字母个数，合法情况只有三种：全大写、全小写、仅首字母大写。

    .text
    .globl  detectCapitalUse
    .type   detectCapitalUse, @function
detectCapitalUse:
    xorl    %ecx, %ecx
    xorl    %edx, %edx
.Ldc_loop:
    movzbl  (%rdi,%rdx), %eax
    testb   %al, %al
    jz      .Ldc_done
    incl    %edx
    cmpb    $65, %al
    jb      .Ldc_next
    cmpb    $90, %al
    ja      .Ldc_next
    incl    %ecx
.Ldc_next:
    jmp     .Ldc_loop
.Ldc_done:
    testl   %ecx, %ecx
    jz      .Ldc_yes
    cmpl    %edx, %ecx
    je      .Ldc_yes
    cmpl    $1, %ecx
    jne     .Ldc_no
    movzbl  (%rdi), %eax
    cmpb    $65, %al
    jb      .Ldc_no
    cmpb    $90, %al
    ja      .Ldc_no
.Ldc_yes:
    movl    $1, %eax
    ret
.Ldc_no:
    xorl    %eax, %eax
    ret
    .size   detectCapitalUse, .-detectCapitalUse

    .section .note.GNU-stack,"",@progbits
