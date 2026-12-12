# LeetCode 890. Find and Replace Pattern
# char **findAndReplacePattern(char **words, int wordsSize, char *pattern,
#                              int *returnSize)
#
# 每个单词与 pattern 必须构成双射：两个方向的单字符映射都不能冲突。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = pattern, rcx = returnSize

    .text
    .globl  findAndReplacePattern
    .type   findAndReplacePattern, @function
findAndReplacePattern:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movq    %rdi, %rbx              # words
    movl    %esi, %r12d             # wordsSize
    movq    %rdx, %r13              # pattern
    movq    %rcx, %r14              # returnSize
    xorl    %ebp, %ebp              # 命中数
    movl    %ebp, (%rsp)            # i

.Lfr_wloop:
    movl    (%rsp), %eax
    cmpl    %r12d, %eax
    jge     .Lfr_wdone
    # 清空映射表
    leaq    m1(%rip), %rdi
    xorl    %ecx, %ecx
.Lfr_clr1:
    movb    $0, (%rdi,%rcx)
    incl    %ecx
    cmpl    $256, %ecx
    jl      .Lfr_clr1
    leaq    m2(%rip), %rdi
    xorl    %ecx, %ecx
.Lfr_clr2:
    movb    $0, (%rdi,%rcx)
    incl    %ecx
    cmpl    $256, %ecx
    jl      .Lfr_clr2
    # 取单词指针
    movslq  (%rsp), %rax
    movq    (%rbx,%rax,8), %r15
    xorl    %ecx, %ecx              # 字符下标
.Lfr_cloop:
    movzbl  (%r15,%rcx), %eax
    movzbl  (%r13,%rcx), %edx
    testl   %eax, %eax
    jnz     .Lfr_hasw
    testl   %edx, %edx
    jnz     .Lfr_nextw              # 长度不同
    jmp     .Lfr_match
.Lfr_hasw:
    testl   %edx, %edx
    jz      .Lfr_nextw
    leaq    m1(%rip), %rdi
    movzbl  (%rdi,%rax), %r8d
    testl   %r8d, %r8d
    jnz     .Lfr_chk1
    movb    %dl, (%rdi,%rax)
    jmp     .Lfr_chk2
.Lfr_chk1:
    cmpl    %edx, %r8d
    jne     .Lfr_nextw
.Lfr_chk2:
    leaq    m2(%rip), %rdi
    movzbl  (%rdi,%rdx), %r8d
    testl   %r8d, %r8d
    jnz     .Lfr_chk3
    movb    %al, (%rdi,%rdx)
    jmp     .Lfr_adv
.Lfr_chk3:
    cmpl    %eax, %r8d
    jne     .Lfr_nextw
.Lfr_adv:
    incl    %ecx
    jmp     .Lfr_cloop
.Lfr_match:
    leaq    outw(%rip), %rdi
    movslq  %ebp, %rax
    movq    %r15, (%rdi,%rax,8)
    incl    %ebp
.Lfr_nextw:
    incl    (%rsp)
    jmp     .Lfr_wloop
.Lfr_wdone:
    movl    %ebp, (%r14)
    leaq    outw(%rip), %rax
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findAndReplacePattern, .-findAndReplacePattern

    .bss
m1:
    .zero   256
m2:
    .zero   256
    .align  8
outw:
    .zero   1600

    .section .note.GNU-stack,"",@progbits