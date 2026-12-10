# LeetCode 2182. Construct String With Repeat Limit
# char *repeatLimitedString(char *s, int repeatLimit)
# 统计 26 个字母的出现次数，每次尽量取当前能取的最大字母；
# 若该字母已经连续使用了 repeatLimit 次，则退而取次大的字母。
#
# System V AMD64 ABI: rdi = s, esi = repeatLimit

    .text
    .globl  repeatLimitedString
    .type   repeatLimitedString, @function
repeatLimitedString:
    leaq    letter_count(%rip), %r8
    xorl    %ecx, %ecx
.Lrl_clear:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lrl_clear

    movl    %esi, %edx              # repeatLimit（edx 保持不变）
    xorl    %ecx, %ecx
.Lrl_count:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lrl_build_init
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lrl_count

.Lrl_build_init:
    leaq    repeat_result(%rip), %r9
    xorl    %r10d, %r10d            # 输出长度
    movl    $-1, %r11d              # 上一个字符
    xorl    %esi, %esi              # 当前连续长度

.Lrl_build:
    movl    $25, %ecx               # 从 z 开始找
.Lrl_find:
    testl   %ecx, %ecx
    js      .Lrl_done
    cmpl    $0, (%r8,%rcx,4)
    jle     .Lrl_find_next
    cmpl    %r11d, %ecx
    jne     .Lrl_take
    cmpl    %edx, %esi
    jl      .Lrl_take
.Lrl_find_next:
    decl    %ecx
    jmp     .Lrl_find

.Lrl_take:
    leal    97(%rcx), %eax          # 'a' + 字母序号
    movb    %al, (%r9,%r10)
    incl    %r10d
    decl    (%r8,%rcx,4)
    cmpl    %r11d, %ecx
    jne     .Lrl_new_run
    incl    %esi
    jmp     .Lrl_build
.Lrl_new_run:
    movl    %ecx, %r11d
    movl    $1, %esi
    jmp     .Lrl_build

.Lrl_done:
    movb    $0, (%r9,%r10)
    movq    %r9, %rax
    ret
    .size   repeatLimitedString, .-repeatLimitedString

    .bss
    .align  4
letter_count:
    .zero   104
repeat_result:
    .zero   100002

    .section .note.GNU-stack,"",@progbits