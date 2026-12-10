# LeetCode 1737. Change Minimum Characters to Satisfy One of Three Conditions
# int minCharacters(char *a, char *b)
# 统计两个字符串中 26 个字母的频次，分别计算三种条件的代价：
#   1. a 的所有字符都小于 b 的所有字符；
#   2. b 的所有字符都小于 a 的所有字符；
#   3. 两个字符串都只由同一个字母组成。
#
# System V AMD64 ABI: rdi = a, rsi = b, 返回值 eax

    .text
    .globl  minCharacters
    .type   minCharacters, @function
minCharacters:
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12              # a
    movq    %rsi, %r13              # b
    leaq    mc_ca(%rip), %r8
    leaq    mc_cb(%rip), %r9

    # 清零两个计数数组
    movq    %r8, %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosl
    movq    %r9, %rdi
    movl    $26, %ecx
    rep stosl

    # 统计 a
    xorl    %ecx, %ecx
.Lmc_count_a:
    movzbl  (%r12,%rcx), %eax
    testl   %eax, %eax
    jz      .Lmc_done_a
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lmc_count_a
.Lmc_done_a:
    movl    %ecx, %r10d             # len(a)

    # 统计 b
    xorl    %ecx, %ecx
.Lmc_count_b:
    movzbl  (%r13,%rcx), %eax
    testl   %eax, %eax
    jz      .Lmc_done_b
    subl    $97, %eax
    incl    (%r9,%rax,4)
    incl    %ecx
    jmp     .Lmc_count_b
.Lmc_done_b:
    movl    %ecx, %r11d             # len(b)

    # 条件 3：统一成一个字母
    movl    $0x7fffffff, %esi       # best
    xorl    %ecx, %ecx
.Lmc_cond3:
    cmpl    $26, %ecx
    jge     .Lmc_cond12
    movl    %r10d, %eax
    subl    (%r8,%rcx,4), %eax
    movl    %r11d, %edi
    subl    (%r9,%rcx,4), %edi
    addl    %edi, %eax
    cmpl    %esi, %eax
    jge     .Lmc_c3_next
    movl    %eax, %esi
.Lmc_c3_next:
    incl    %ecx
    jmp     .Lmc_cond3

.Lmc_cond12:
    # 阈值 t = -1：a 全部改到 t 以上，或 b 全部改到 t 以上
    cmpl    %esi, %r10d
    jge     .Lmc_t_minus1_b
    movl    %r10d, %esi
.Lmc_t_minus1_b:
    cmpl    %esi, %r11d
    jge     .Lmc_t0
    movl    %r11d, %esi

.Lmc_t0:
    xorl    %edi, %edi              # prefixA
    xorl    %edx, %edx              # prefixB
    xorl    %ecx, %ecx              # t = 0..25
.Lmc_t_loop:
    cmpl    $26, %ecx
    jge     .Lmc_done
    addl    (%r8,%rcx,4), %edi
    addl    (%r9,%rcx,4), %edx

    # 条件 1：a 不大于 t，b 大于 t
    movl    %r10d, %eax
    subl    %edi, %eax
    addl    %edx, %eax
    cmpl    %esi, %eax
    jge     .Lmc_cond2
    movl    %eax, %esi
.Lmc_cond2:
    # 条件 2：b 不大于 t，a 大于 t
    movl    %r11d, %eax
    subl    %edx, %eax
    addl    %edi, %eax
    cmpl    %esi, %eax
    jge     .Lmc_t_next
    movl    %eax, %esi
.Lmc_t_next:
    incl    %ecx
    jmp     .Lmc_t_loop

.Lmc_done:
    movl    %esi, %eax
    popq    %r13
    popq    %r12
    ret
    .size   minCharacters, .-minCharacters

    .bss
    .align  4
mc_ca:
    .zero   104
mc_cb:
    .zero   104

    .section .note.GNU-stack,"",@progbits