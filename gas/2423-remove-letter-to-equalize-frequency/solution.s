# LeetCode 2423. Remove Letter To Equalize Frequency
# bool equalFrequency(char *word)
# 统计每个字母出现次数，然后尝试删除每一个出现过的字母，
# 检查删除后所有非零频次是否完全相等。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  equalFrequency
    .type   equalFrequency, @function
equalFrequency:
    leaq    ef_counts(%rip), %r8
    xorl    %eax, %eax
.Lef_zero:
    cmpl    $26, %eax
    jge     .Lef_count
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lef_zero

.Lef_count:
    xorl    %ecx, %ecx
.Lef_count_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lef_try
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lef_count_loop

.Lef_try:
    xorl    %r9d, %r9d              # 待删除的字母下标
.Lef_try_loop:
    cmpl    $26, %r9d
    jge     .Lef_false
    cmpl    $0, (%r8,%r9,4)
    je      .Lef_next_letter
    decl    (%r8,%r9,4)             # 尝试删除一个该字母

    movl    $-1, %r10d              # 目标频次
    xorl    %r11d, %r11d
.Lef_check:
    cmpl    $26, %r11d
    jge     .Lef_good
    movl    (%r8,%r11,4), %eax
    testl   %eax, %eax
    jz      .Lef_check_next
    cmpl    $-1, %r10d
    jne     .Lef_compare
    movl    %eax, %r10d
    jmp     .Lef_check_next
.Lef_compare:
    cmpl    %r10d, %eax
    jne     .Lef_bad
.Lef_check_next:
    incl    %r11d
    jmp     .Lef_check

.Lef_bad:
    incl    (%r8,%r9,4)             # 恢复
    jmp     .Lef_next_letter
.Lef_good:
    incl    (%r8,%r9,4)             # 恢复
    movl    $1, %eax
    ret
.Lef_next_letter:
    incl    %r9d
    jmp     .Lef_try_loop

.Lef_false:
    xorl    %eax, %eax
    ret
    .size   equalFrequency, .-equalFrequency

    .bss
    .align  4
ef_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits