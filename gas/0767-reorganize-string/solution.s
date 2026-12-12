# LeetCode 767. Reorganize String
# char *reorganizeString(char *s)
#
# 统计频次；若最大频次 > (n+1)/2 则不可能。否则按频次从大到小，
# 依次把字符填到 0,2,4,... 位置，越界后从 1 接着隔位填。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  reorganizeString
    .type   reorganizeString, @function
reorganizeString:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    leaq    g_cnt(%rip), %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosl

    xorl    %ebx, %ebx              # 长度
.Lrs_clen:
    movb    (%r12,%rbx), %al
    testb   %al, %al
    jz      .Lrs_len_done
    movzbl  %al, %eax
    subl    $97, %eax               # 'a'
    leaq    g_cnt(%rip), %rdi
    movslq  %eax, %rax
    incl    (%rdi,%rax,4)
    incl    %ebx
    jmp     .Lrs_clen
.Lrs_len_done:
    testl   %ebx, %ebx
    jz      .Lrs_empty

    leaq    g_cnt(%rip), %rsi
    xorl    %ecx, %ecx
    xorl    %r13d, %r13d            # 最大频次
.Lrs_max:
    cmpl    $26, %ecx
    jge     .Lrs_maxdone
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %edx
    cmpl    %r13d, %edx
    jle     .Lrs_maxnext
    movl    %edx, %r13d
.Lrs_maxnext:
    incl    %ecx
    jmp     .Lrs_max
.Lrs_maxdone:

    movl    %ebx, %eax
    incl    %eax
    shrl    $1, %eax
    cmpl    %eax, %r13d
    jg      .Lrs_empty

    # 插入排序：按频次降序生成字母顺序
    leaq    g_cnt(%rip), %rsi
    leaq    g_ord(%rip), %rdi
    xorl    %ecx, %ecx
.Lrs_ini:
    cmpl    $26, %ecx
    jge     .Lrs_sort
    movl    %ecx, %eax
    movl    %eax, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lrs_ini
.Lrs_sort:
    movl    $1, %ecx
.Lrs_si:
    cmpl    $26, %ecx
    jge     .Lrs_fill
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %r8d
    movslq  %r8d, %r8
    movl    (%rsi,%r8,4), %r9d
    movl    %ecx, %edx
.Lrs_sj:
    testl   %edx, %edx
    jle     .Lrs_place
    movslq  %edx, %rax
    movl    -4(%rdi,%rax,4), %r10d
    movslq  %r10d, %r10
    movl    (%rsi,%r10,4), %r11d
    cmpl    %r9d, %r11d
    jge     .Lrs_place
    movl    %edx, %eax
    movslq  %eax, %rax
    movl    %r10d, (%rdi,%rax,4)
    decl    %edx
    jmp     .Lrs_sj
.Lrs_place:
    movl    %edx, %eax
    movslq  %eax, %rax
    movl    %r8d, (%rdi,%rax,4)
    incl    %ecx
    jmp     .Lrs_si

.Lrs_fill:
    leaq    g_out(%rip), %r8
    xorl    %r9d, %r9d              # 写位置
    xorl    %ecx, %ecx              # 遍历 26 个字母槽
.Lrs_fl:
    cmpl    $26, %ecx
    jge     .Lrs_fdone
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx     # 字母
    movl    (%rsi,%rdx,4), %r10d    # 该字母剩余次数
    movslq  %edx, %rdx
.Lrs_fcnt:
    testl   %r10d, %r10d
    jz      .Lrs_fnext
    cmpl    %ebx, %r9d
    jl      .Lrs_put
    movl    $1, %r9d
.Lrs_put:
    movl    %edx, %eax
    addl    $97, %eax               # 'a'
    movslq  %r9d, %r11
    movb    %al, (%r8,%r11)
    addl    $2, %r9d
    decl    %r10d
    jmp     .Lrs_fcnt
.Lrs_fnext:
    incl    %ecx
    jmp     .Lrs_fl
.Lrs_fdone:
    movslq  %ebx, %rax
    movb    $0, (%r8,%rax)
    movq    %r8, %rax
    jmp     .Lrs_ret

.Lrs_empty:
    leaq    g_out(%rip), %r8
    movb    $0, (%r8)
    movq    %r8, %rax
.Lrs_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   reorganizeString, .-reorganizeString

    .bss
    .align  4
g_cnt:
    .zero   104
g_ord:
    .zero   104
g_out:
    .zero   512

    .section .note.GNU-stack,"",@progbits
