# LeetCode 2273. Find Resultant Array After Removing Anagrams
# char **removeAnagrams(char **words, int wordsSize, int *returnSize)
# 依次扫描单词，计算字母计数签名。若与上一个保留单词的签名相同，则跳过。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = returnSize

    .text
    .globl  removeAnagrams
    .type   removeAnagrams, @function
removeAnagrams:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    leaq    ra_res(%rip), %r10
    leaq    ra_sig(%rip), %r11
    leaq    ra_prev(%rip), %r9
    xorl    %r15d, %r15d            # output count
    xorl    %ebx, %ebx              # word index
    xorl    %ebp, %ebp              # has previous signature

.Lra_loop:
    cmpl    %r13d, %ebx
    jge     .Lra_done
    movq    (%r12,%rbx,8), %r8

    # 清空签名
    movq    %r11, %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosl

    # 统计字母
    xorl    %ecx, %ecx
.Lra_count:
    movzbl  (%r8,%rcx), %eax
    testl   %eax, %eax
    jz      .Lra_count_done
    subl    $97, %eax               # 'a'
    incl    (%r11,%rax,4)
    incl    %ecx
    jmp     .Lra_count
.Lra_count_done:
    testl   %ebp, %ebp
    jz      .Lra_keep

    # 与上一个保留单词比较
    xorl    %ecx, %ecx
.Lra_compare:
    cmpl    $26, %ecx
    jge     .Lra_skip
    movl    (%r11,%rcx,4), %eax
    cmpl    (%r9,%rcx,4), %eax
    jne     .Lra_keep
    incl    %ecx
    jmp     .Lra_compare

.Lra_keep:
    # 保存签名
    xorl    %ecx, %ecx
.Lra_copy_sig:
    cmpl    $26, %ecx
    jge     .Lra_copied
    movl    (%r11,%rcx,4), %eax
    movl    %eax, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lra_copy_sig
.Lra_copied:
    movq    %r8, (%r10,%r15,8)
    incl    %r15d
    movl    $1, %ebp
.Lra_skip:
    incl    %ebx
    jmp     .Lra_loop

.Lra_done:
    movl    %r15d, (%r14)
    movq    %r10, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   removeAnagrams, .-removeAnagrams

    .bss
    .align  8
ra_res:
    .zero   8008
    .align  4
ra_sig:
    .zero   104
ra_prev:
    .zero   104

    .section .note.GNU-stack,"",@progbits