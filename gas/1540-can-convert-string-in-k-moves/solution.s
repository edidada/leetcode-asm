# LeetCode 1540. Can Convert String in K Moves
# bool canConvertString(char *s, char *t, int k)
# 对每个位置求需要右移的位数 d（0..25）。同一个 d 第 c 次使用需要 d + 26*(c-1)
# 步，只要所有位置的需求都不超过 k 即可。
#
# System V AMD64 ABI: rdi = s, rsi = t, edx = k

    .text
    .globl  canConvertString
    .type   canConvertString, @function
canConvertString:
    movl    %edx, %r9d              # 保存 k
    leaq    convert_counts(%rip), %r8
    xorl    %ecx, %ecx
.Lcv_zero:
    cmpl    $26, %ecx
    jge     .Lcv_loop_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcv_zero

.Lcv_loop_init:
    xorl    %ecx, %ecx
.Lcv_loop:
    movb    (%rdi,%rcx), %al
    movb    (%rsi,%rcx), %dl
    testb   %al, %al
    jnz     .Lcv_have_s
    testb   %dl, %dl
    jz      .Lcv_true
    jmp     .Lcv_false
.Lcv_have_s:
    testb   %dl, %dl
    jz      .Lcv_false
    movzbl  %al, %eax
    movzbl  %dl, %edx
    subl    %eax, %edx
    jns     .Lcv_positive
    addl    $26, %edx
.Lcv_positive:
    testl   %edx, %edx
    jz      .Lcv_next
    movl    (%r8,%rdx,4), %eax
    incl    %eax
    movl    %eax, (%r8,%rdx,4)
    decl    %eax
    imull   $26, %eax, %eax
    addl    %edx, %eax
    cmpl    %r9d, %eax
    jg      .Lcv_false
.Lcv_next:
    incl    %ecx
    jmp     .Lcv_loop

.Lcv_true:
    movl    $1, %eax
    ret
.Lcv_false:
    xorl    %eax, %eax
    ret
    .size   canConvertString, .-canConvertString

    .bss
    .align  4
convert_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits