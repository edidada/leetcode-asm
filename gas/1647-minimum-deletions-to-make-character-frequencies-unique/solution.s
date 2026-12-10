# LeetCode 1647. Minimum Deletions to Make Character Frequencies Unique
# int minDeletions(char *s)
# 统计每个字符的出现次数，再让每个频次互不相同：
# 若当前频次已被占用，就不断减一并累计删除次数。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minDeletions
    .type   minDeletions, @function
minDeletions:
    movq    %rdi, %r10              # 保存字符串指针
    leaq    md_counts(%rip), %r8
    leaq    md_used(%rip), %r9

    # 清零计数数组与频次占用表
    movq    %r8, %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosl
    movq    %r9, %rdi
    movl    $100001, %ecx
    rep stosb
    movq    %r10, %rdi

    # 统计频次
.Lmd_char:
    movzbl  (%rdi), %eax
    testl   %eax, %eax
    jz      .Lmd_process
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incq    %rdi
    jmp     .Lmd_char

.Lmd_process:
    xorl    %r10d, %r10d            # 删除次数
    xorl    %ecx, %ecx              # 字符
.Lmd_next_char:
    cmpl    $26, %ecx
    jge     .Lmd_done
    movl    (%r8,%rcx,4), %edx      # 当前频次
.Lmd_reduce:
    testl   %edx, %edx
    jz      .Lmd_mark
    cmpb    $0, (%r9,%rdx)
    je      .Lmd_mark
    decl    %edx
    incl    %r10d
    jmp     .Lmd_reduce
.Lmd_mark:
    testl   %edx, %edx
    jz      .Lmd_skip_mark
    movb    $1, (%r9,%rdx)
.Lmd_skip_mark:
    incl    %ecx
    jmp     .Lmd_next_char

.Lmd_done:
    movl    %r10d, %eax
    ret
    .size   minDeletions, .-minDeletions

    .bss
    .align  4
md_counts:
    .zero   104
md_used:
    .zero   100001

    .section .note.GNU-stack,"",@progbits