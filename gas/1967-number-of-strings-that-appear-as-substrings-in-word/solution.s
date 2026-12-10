# LeetCode 1967. Number of Strings That Appear as Substrings in Word
# int numOfStrings(char **patterns, int patternsSize, char *word)
# 对每个模式串在 word 中做朴素子串匹配，统计出现过的数量。
#
# System V AMD64 ABI: rdi = patterns, esi = patternsSize, rdx = word, 返回值 eax

    .text
    .globl  numOfStrings
    .type   numOfStrings, @function
numOfStrings:
    pushq   %rbx
    pushq   %r12

    xorl    %r8d, %r8d              # 答案
    xorl    %r9d, %r9d              # 模式串下标
.Lns_outer:
    cmpl    %esi, %r9d
    jge     .Lns_done
    movq    (%rdi,%r9,8), %r10      # 当前模式串
    xorl    %r11d, %r11d            # 模式串长度
.Lns_plen:
    cmpb    $0, (%r10,%r11)
    je      .Lns_have_len
    incl    %r11d
    jmp     .Lns_plen
.Lns_have_len:
    testl   %r11d, %r11d
    jz      .Lns_found              # 空串总能匹配
    xorl    %ecx, %ecx              # 起始位置
.Lns_try:
    leaq    (%rdx,%rcx), %rbx
    cmpb    $0, (%rbx)
    je      .Lns_next
    xorl    %eax, %eax              # 匹配下标
.Lns_cmp:
    cmpl    %r11d, %eax
    jge     .Lns_found
    movb    (%rbx,%rax), %r12b
    cmpb    (%r10,%rax), %r12b
    jne     .Lns_advance
    incl    %eax
    jmp     .Lns_cmp
.Lns_advance:
    incl    %ecx
    jmp     .Lns_try
.Lns_found:
    incl    %r8d
.Lns_next:
    incl    %r9d
    jmp     .Lns_outer
.Lns_done:
    movl    %r8d, %eax
    popq    %r12
    popq    %rbx
    ret
    .size   numOfStrings, .-numOfStrings

    .section .note.GNU-stack,"",@progbits