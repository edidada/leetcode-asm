# LeetCode 3223. Minimum Length of String After Operations
# int minimumLength(char *s)
# 统计每个字符出现次数。对某个字符：
#   出现 0 次贡献 0；出现奇数次最终可减到 1；出现偶数次最终可减到 2。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimumLength
    .type   minimumLength, @function
minimumLength:
    leaq    ml_cnt(%rip), %r8
    xorl    %ecx, %ecx
.Lml_zero:
    cmpl    $26, %ecx
    jge     .Lml_count_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lml_zero
.Lml_count_init:
    xorl    %ecx, %ecx
.Lml_count:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lml_sum_init
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lml_count
.Lml_sum_init:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lml_sum:
    cmpl    $26, %ecx
    jge     .Lml_done
    movl    (%r8,%rcx,4), %edx
    testl   %edx, %edx
    jz      .Lml_next
    testl   $1, %edx
    jz      .Lml_even
    incl    %eax
    jmp     .Lml_next
.Lml_even:
    addl    $2, %eax
.Lml_next:
    incl    %ecx
    jmp     .Lml_sum
.Lml_done:
    ret
    .size   minimumLength, .-minimumLength

    .bss
    .align  8
ml_cnt:
    .zero   104

    .section .note.GNU-stack,"",@progbits