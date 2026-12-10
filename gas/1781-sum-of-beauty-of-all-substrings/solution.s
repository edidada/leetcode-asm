# LeetCode 1781. Sum of Beauty of All Substrings
# int beautySum(char *s)
# 枚举所有子串，维护 26 个字母的出现次数，子串美丽度为出现次数的最大值减最小值
# （最小值只统计出现过的字母）。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  beautySum
    .type   beautySum, @function
beautySum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    xorl    %r12d, %r12d            # 字符串长度
.Lbs_len:
    cmpb    $0, (%rbx,%r12)
    je      .Lbs_len_done
    incl    %r12d
    jmp     .Lbs_len
.Lbs_len_done:
    xorl    %r15d, %r15d            # 答案
    leaq    beauty_cnt(%rip), %r9
    xorl    %r13d, %r13d            # 子串起点

.Lbs_outer:
    cmpl    %r12d, %r13d
    jge     .Lbs_done
    xorl    %ecx, %ecx
.Lbs_zero:
    cmpl    $26, %ecx
    jge     .Lbs_inner_init
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lbs_zero

.Lbs_inner_init:
    movl    %r13d, %r14d            # 子串终点
.Lbs_inner:
    cmpl    %r12d, %r14d
    jge     .Lbs_next_outer
    movzbl  (%rbx,%r14), %eax
    subl    $97, %eax               # 'a'
    incl    (%r9,%rax,4)

    xorl    %r10d, %r10d            # max count
    movl    $0x7fffffff, %r11d      # min count
    xorl    %ecx, %ecx
.Lbs_scan:
    cmpl    $26, %ecx
    jge     .Lbs_add
    movl    (%r9,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lbs_scan_next
    cmpl    %r10d, %eax
    jle     .Lbs_chk_min
    movl    %eax, %r10d
.Lbs_chk_min:
    cmpl    %r11d, %eax
    jge     .Lbs_scan_next
    movl    %eax, %r11d
.Lbs_scan_next:
    incl    %ecx
    jmp     .Lbs_scan

.Lbs_add:
    movl    %r10d, %eax
    subl    %r11d, %eax
    addl    %eax, %r15d
    incl    %r14d
    jmp     .Lbs_inner

.Lbs_next_outer:
    incl    %r13d
    jmp     .Lbs_outer

.Lbs_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   beautySum, .-beautySum

    .bss
    .align  4
beauty_cnt:
    .zero   104

    .section .note.GNU-stack,"",@progbits