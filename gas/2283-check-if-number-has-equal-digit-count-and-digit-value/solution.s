# LeetCode 2283. Check if Number Has Equal Digit Count and Digit Value
# bool digitCount(char *num)
# 先统计每个数字出现的次数，再检查第 i 位是否等于数字 i 的出现次数。
#
# System V AMD64 ABI: rdi = num, 返回值 eax

    .text
    .globl  digitCount
    .type   digitCount, @function
digitCount:
    leaq    digit_counts(%rip), %r8
    xorl    %ecx, %ecx

.Ldc_zero:
    cmpl    $10, %ecx
    jge     .Ldc_count_start
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Ldc_zero

.Ldc_count_start:
    xorl    %ecx, %ecx
.Ldc_count:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Ldc_verify
    movzbl  %al, %edx
    subl    $48, %edx               # '0'
    incl    (%r8,%rdx,4)
    incl    %ecx
    jmp     .Ldc_count

.Ldc_verify:
    xorl    %ecx, %ecx
.Ldc_vloop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Ldc_true
    movzbl  %al, %edx
    subl    $48, %edx               # 该位期望的出现次数
    movl    (%r8,%rcx,4), %esi      # 数字 ecx 的实际出现次数
    cmpl    %edx, %esi
    jne     .Ldc_false
    incl    %ecx
    jmp     .Ldc_vloop

.Ldc_true:
    movl    $1, %eax
    ret
.Ldc_false:
    xorl    %eax, %eax
    ret
    .size   digitCount, .-digitCount

    .bss
    .align  4
digit_counts:
    .zero   40

    .section .note.GNU-stack,"",@progbits