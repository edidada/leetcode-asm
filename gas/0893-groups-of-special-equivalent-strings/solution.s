# LeetCode 893. Groups of Special-Equivalent Strings
# int numSpecialEquivGroups(char **words, int wordsSize)
#
# 两个串特殊等价 <=> 偶数位字符集合与奇数位字符集合分别相同。用 52 字节计数向量做键。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

    .text
    .globl  numSpecialEquivGroups
    .type   numSpecialEquivGroups, @function
numSpecialEquivGroups:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    xorl    %r13d, %r13d            # 单词下标
.Lsg_wloop:
    cmpl    %r12d, %r13d
    jge     .Lsg_wdone
    movslq  %r13d, %rax
    movq    (%rbx,%rax,8), %rsi
    # 键基址 = keys + i*52
    movl    %r13d, %eax
    imull   $52, %eax
    leaq    keys(%rip), %rdi
    movslq  %eax, %rax
    addq    %rax, %rdi
    # 清零 52 字节
    xorl    %ecx, %ecx
.Lsg_kc:
    cmpl    $52, %ecx
    jge     .Lsg_kcd
    movb    $0, (%rdi,%rcx)
    incl    %ecx
    jmp     .Lsg_kc
.Lsg_kcd:
    xorl    %ecx, %ecx
.Lsg_cnt:
    movzbl  (%rsi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lsg_cntd
    subl    $97, %eax               # 'a'
    movl    %ecx, %edx
    andl    $1, %edx                # 奇偶位
    imull   $26, %edx
    addl    %eax, %edx
    movslq  %edx, %rdx
    incb    (%rdi,%rdx)
    incl    %ecx
    jmp     .Lsg_cnt
.Lsg_cntd:
    incl    %r13d
    jmp     .Lsg_wloop
.Lsg_wdone:
    xorl    %r14d, %r14d            # 去重后的组数
    xorl    %r13d, %r13d
.Lsg_dloop:
    cmpl    %r12d, %r13d
    jge     .Lsg_dlone
    movl    %r13d, %eax
    imull   $52, %eax
    leaq    keys(%rip), %rsi
    movslq  %eax, %rax
    addq    %rax, %rsi
    xorl    %ebp, %ebp              # 已存键下标
.Lsg_cmpl:
    cmpl    %r14d, %ebp
    jge     .Lsg_newkey
    movl    %ebp, %eax
    imull   $52, %eax
    leaq    dkeys(%rip), %rdi
    movslq  %eax, %rax
    addq    %rax, %rdi
    xorl    %ecx, %ecx
.Lsg_bytes:
    cmpl    $52, %ecx
    jge     .Lsg_dup
    movzbl  (%rsi,%rcx), %eax
    cmpb    (%rdi,%rcx), %al
    jne     .Lsg_nextk
    incl    %ecx
    jmp     .Lsg_bytes
.Lsg_nextk:
    incl    %ebp
    jmp     .Lsg_cmpl
.Lsg_newkey:
    # 复制到 dkeys[r14]
    movl    %r14d, %eax
    imull   $52, %eax
    leaq    dkeys(%rip), %rdi
    movslq  %eax, %rax
    addq    %rax, %rdi
    xorl    %ecx, %ecx
.Lsg_cp:
    cmpl    $52, %ecx
    jge     .Lsg_cpd
    movzbl  (%rsi,%rcx), %eax
    movb    %al, (%rdi,%rcx)
    incl    %ecx
    jmp     .Lsg_cp
.Lsg_cpd:
    incl    %r14d
.Lsg_dup:
    incl    %r13d
    jmp     .Lsg_dloop
.Lsg_dlone:
    movl    %r14d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numSpecialEquivGroups, .-numSpecialEquivGroups

    .bss
    .align  4
keys:
    .zero   52000
dkeys:
    .zero   52000

    .section .note.GNU-stack,"",@progbits