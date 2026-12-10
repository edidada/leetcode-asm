# LeetCode 383. Ransom Note
# bool canConstruct(char *ransomNote, char *magazine)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = ransomNote, rsi = magazine, 返回值 al
# 先统计杂志字母数量，再用赎金信逐字消耗，出现负数即失败

    .text
    .globl  canConstruct
    .type   canConstruct, @function
canConstruct:
    leaq    magazine_counts(%rip), %r8
    xorl    %ecx, %ecx
.Lcn3_zero:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lcn3_zero
    xorl    %ecx, %ecx
.Lcn3_count:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Lcn3_consume_start
    subl    $97, %eax               # - 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lcn3_count
.Lcn3_consume_start:
    xorl    %ecx, %ecx
.Lcn3_consume:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lcn3_true
    subl    $97, %eax
    decl    (%r8,%rax,4)
    js      .Lcn3_false             # 该字母不够用
    incl    %ecx
    jmp     .Lcn3_consume
.Lcn3_true:
    movl    $1, %eax
    ret
.Lcn3_false:
    xorl    %eax, %eax
    ret
    .size   canConstruct, .-canConstruct

    .bss
    .align  4
magazine_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits