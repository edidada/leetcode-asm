# LeetCode 748. Shortest Completing Word
# char *shortestCompletingWord(char *licensePlate, char **words, int wordsSize)
# 统计牌照里的字母需求（忽略大小写与非字母），再逐个单词检查是否覆盖需求，
# 记录长度最短者（同长度保留先出现的）。
#
# System V AMD64 ABI: rdi = licensePlate, rsi = words, edx = wordsSize

    .text
    .globl  shortestCompletingWord
    .type   shortestCompletingWord, @function
shortestCompletingWord:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rsi, %r12              # words
    movl    %edx, %r13d             # wordsSize
    movq    %rdi, %rsi              # 牌照字符串
    leaq    sc_need(%rip), %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosb

    # 统计牌照需求
.Lsc_plate:
    movzbl  (%rsi), %eax
    testl   %eax, %eax
    jz      .Lsc_plated
    cmpl    $65, %eax               # 'A'
    jb      .Lsc_pnext
    cmpl    $90, %eax               # 'Z'
    jbe     .Lsc_plower
    cmpl    $97, %eax               # 'a'
    jb      .Lsc_pnext
    cmpl    $122, %eax              # 'z'
    ja      .Lsc_pnext
    jmp     .Lsc_pstore
.Lsc_plower:
    addl    $32, %eax
.Lsc_pstore:
    subl    $97, %eax               # 'a'
    leaq    sc_need(%rip), %rdi
    incb    (%rdi,%rax)
.Lsc_pnext:
    incq    %rsi
    jmp     .Lsc_plate
.Lsc_plated:
    xorq    %r15, %r15              # 最优单词指针
    movl    $0x7fffffff, %ebp       # 最优长度
    xorl    %ebx, %ebx              # i
.Lsc_outer:
    cmpl    %r13d, %ebx
    jge     .Lsc_done
    movslq  %ebx, %rax
    movq    (%r12,%rax,8), %r14     # 当前单词
    leaq    sc_cnt(%rip), %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosb
    movq    %r14, %rsi
    xorl    %r8d, %r8d              # 长度
.Lsc_count:
    movzbl  (%rsi), %eax
    testl   %eax, %eax
    jz      .Lsc_check
    subl    $97, %eax               # 'a'
    leaq    sc_cnt(%rip), %rdi
    incb    (%rdi,%rax)
    incl    %r8d
    incq    %rsi
    jmp     .Lsc_count
.Lsc_check:
    leaq    sc_need(%rip), %rsi
    leaq    sc_cnt(%rip), %rdi
    xorl    %ecx, %ecx
.Lsc_cmp:
    cmpl    $26, %ecx
    jge     .Lsc_ok
    movzbl  (%rsi,%rcx), %eax
    cmpb    (%rdi,%rcx), %al
    ja      .Lsc_next
    incl    %ecx
    jmp     .Lsc_cmp
.Lsc_ok:
    cmpl    %ebp, %r8d
    jge     .Lsc_next
    movl    %r8d, %ebp
    movq    %r14, %r15
.Lsc_next:
    incl    %ebx
    jmp     .Lsc_outer
.Lsc_done:
    movq    %r15, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   shortestCompletingWord, .-shortestCompletingWord

    .bss
    .align  4
sc_need:
    .zero   26
sc_cnt:
    .zero   26

    .section .note.GNU-stack,"",@progbits
