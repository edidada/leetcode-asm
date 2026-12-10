# LeetCode 2068. Check Whether Two Strings are Almost Equivalent
# bool checkAlmostEquivalent(char *word1, char *word2)
# 统计两个字符串的字符频次差，任意字母的差值绝对值都不超过 3 即为真。
#
# System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 eax (0/1)

    .text
    .globl  checkAlmostEquivalent
    .type   checkAlmostEquivalent, @function
checkAlmostEquivalent:
    subq    $128, %rsp
    movq    %rdi, %r9               # word1
    movq    %rsi, %r10              # word2
    movq    %rsp, %r8               # diff[26]
    xorl    %eax, %eax
    movl    $32, %ecx
    movq    %r8, %rdi
    cld
    rep stosl                       # 清零 128 字节

    movq    %r9, %rdi
.Lca_l1:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lca_second
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incq    %rdi
    jmp     .Lca_l1

.Lca_second:
    movq    %r10, %rdi
.Lca_l2:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lca_check
    subl    $97, %eax
    decl    (%r8,%rax,4)
    incq    %rdi
    jmp     .Lca_l2

.Lca_check:
    xorl    %ecx, %ecx
.Lca_chk_loop:
    cmpl    $26, %ecx
    jge     .Lca_yes
    movl    (%r8,%rcx,4), %eax
    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # |diff|
    cmpl    $3, %eax
    jg      .Lca_no
    incl    %ecx
    jmp     .Lca_chk_loop

.Lca_yes:
    movl    $1, %eax
    addq    $128, %rsp
    ret
.Lca_no:
    xorl    %eax, %eax
    addq    $128, %rsp
    ret
    .size   checkAlmostEquivalent, .-checkAlmostEquivalent

    .section .note.GNU-stack,"",@progbits