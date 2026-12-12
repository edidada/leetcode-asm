# LeetCode 884. Uncommon Words from Two Sentences
# char **uncommonFromSentences(char *s1, char *s2, int *returnSize)
# 把两句话切成词表（指针 + 长度），统计每个词在整个词表中出现的次数，
# 只出现一次的词拷进字符池作为答案。
#
# System V AMD64 ABI: rdi = s1, rsi = s2, rdx = returnSize

    .text
    .globl  uncommonFromSentences
    .type   uncommonFromSentences, @function
uncommonFromSentences:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    pushq   %rsi                    # 暂存 s2
    movq    %rdi, %rsi              # 先处理 s1

    movq    %rdx, %r12              # returnSize
    xorl    %r13d, %r13d            # 词数

    leaq    uw_wp(%rip), %rdi
    leaq    uw_wl(%rip), %rdx
    call    .Luw_tokenize           # 切 s1
    popq    %rsi                    # s2
    leaq    uw_wp(%rip), %rdi
    leaq    uw_wl(%rip), %rdx
    call    .Luw_tokenize

    leaq    uw_wp(%rip), %r14
    leaq    uw_wl(%rip), %r15
    leaq    uw_pool(%rip), %rbx     # 字符池游标
    xorl    %r10d, %r10d            # 答案个数
    xorl    %ebp, %ebp              # i
.Luw_outer:
    cmpl    %r13d, %ebp
    jge     .Luw_done
    xorl    %r9d, %r9d              # 出现次数
    xorl    %r11d, %r11d            # j
.Luw_inner:
    cmpl    %r13d, %r11d
    jge     .Luw_checked
    movslq  %ebp, %rax
    movl    (%r15,%rax,4), %r8d     # 词 i 的长度
    movslq  %r11d, %rax
    movl    (%r15,%rax,4), %ecx     # 词 j 的长度
    cmpl    %ecx, %r8d
    jne     .Luw_nextj
    movslq  %ebp, %rax
    movq    (%r14,%rax,8), %rsi
    movslq  %r11d, %rax
    movq    (%r14,%rax,8), %rdi
    xorl    %ecx, %ecx
.Luw_cmp:
    cmpl    %r8d, %ecx
    jge     .Luw_same
    movzbl  (%rsi,%rcx), %eax
    movzbl  (%rdi,%rcx), %edx
    cmpl    %edx, %eax
    jne     .Luw_nextj
    incl    %ecx
    jmp     .Luw_cmp
.Luw_same:
    incl    %r9d
.Luw_nextj:
    incl    %r11d
    jmp     .Luw_inner
.Luw_checked:
    cmpl    $1, %r9d
    jne     .Luw_nexti
    movq    %rbx, %r9               # 记录本词在池中的起点
    movslq  %ebp, %rax
    movq    (%r14,%rax,8), %rsi
    movl    (%r15,%rax,4), %r8d
    xorl    %ecx, %ecx
.Luw_cp:
    cmpl    %r8d, %ecx
    jge     .Luw_cpend
    movzbl  (%rsi,%rcx), %eax
    movb    %al, (%rbx)
    incq    %rbx
    incl    %ecx
    jmp     .Luw_cp
.Luw_cpend:
    movb    $0, (%rbx)
    incq    %rbx
    leaq    uw_ans(%rip), %rax
    movslq  %r10d, %rdx
    movq    %r9, (%rax,%rdx,8)
    incl    %r10d
.Luw_nexti:
    incl    %ebp
    jmp     .Luw_outer
.Luw_done:
    movl    %r10d, (%r12)
    leaq    uw_ans(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   uncommonFromSentences, .-uncommonFromSentences

# tokenize：rsi = 字符串，rdi = 词指针数组，rdx = 词长度数组，词数累计在 r13d
.Luw_tokenize:
    xorl    %ecx, %ecx              # 词起点
    xorl    %r8d, %r8d              # 扫描位置
.Luw_tchar:
    movzbl  (%rsi,%r8), %eax
    testl   %eax, %eax
    jz      .Luw_tend
    cmpl    $32, %eax               # ' '
    je      .Luw_split
    incl    %r8d
    jmp     .Luw_tchar
.Luw_split:
    movslq  %r13d, %rax
    leaq    (%rsi,%rcx), %r10
    movq    %r10, (%rdi,%rax,8)
    movl    %r8d, %r10d
    subl    %ecx, %r10d
    movl    %r10d, (%rdx,%rax,4)
    incl    %r13d
    leal    1(%r8), %ecx
    incl    %r8d
    jmp     .Luw_tchar
.Luw_tend:
    cmpl    %ecx, %r8d
    jle     .Luw_tdone
    movslq  %r13d, %rax
    leaq    (%rsi,%rcx), %r10
    movq    %r10, (%rdi,%rax,8)
    movl    %r8d, %r10d
    subl    %ecx, %r10d
    movl    %r10d, (%rdx,%rax,4)
    incl    %r13d
.Luw_tdone:
    ret

    .bss
    .align  8
uw_wp:
    .zero   4000
uw_wl:
    .zero   2000
uw_ans:
    .zero   4000
uw_pool:
    .zero   4000

    .section .note.GNU-stack,"",@progbits