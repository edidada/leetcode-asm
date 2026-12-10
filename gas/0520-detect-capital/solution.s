# LeetCode 520. Detect Capital
# bool detectCapitalUse(char *word)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = word, 返回值 al
# 合法情形：全大写、全小写、或只有首字母大写

    .text
    .globl  detectCapitalUse
    .type   detectCapitalUse, @function
detectCapitalUse:
    xorl    %ecx, %ecx              # 长度
    xorl    %edx, %edx              # 大写字母个数
    xorl    %r9d, %r9d              # 首字母是否大写
    movb    (%rdi), %al
    cmpb    $65, %al                # 'A'
    jb      .Ldc_scan
    cmpb    $90, %al                # 'Z'
    ja      .Ldc_scan
    movl    $1, %r9d
.Ldc_scan:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Ldc_check
    cmpb    $65, %al
    jb      .Ldc_next
    cmpb    $90, %al
    ja      .Ldc_next
    incl    %edx
.Ldc_next:
    incl    %ecx
    jmp     .Ldc_scan
.Ldc_check:
    testl   %edx, %edx
    jz      .Ldc_true               # 全小写
    cmpl    %ecx, %edx
    je      .Ldc_true               # 全大写
    cmpl    $1, %edx
    jne     .Ldc_false
    testl   %r9d, %r9d
    jz      .Ldc_false
.Ldc_true:
    movl    $1, %eax
    ret
.Ldc_false:
    xorl    %eax, %eax
    ret
    .size   detectCapitalUse, .-detectCapitalUse

    .section .note.GNU-stack,"",@progbits