# LeetCode 500. Keyboard Row
# char **findWords(char **words, int wordsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 用 26 字母的键盘行号表判断每个单词是否全部落在同一行。

    .section .rodata
row500:
    .string "23321222122233111121131313"

    .bss
    .align  8
out500:
    .zero   1000*8

    .text
    .globl  findWords
    .type   findWords, @function
findWords:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    xorl    %r15d, %r15d
    xorl    %ebx, %ebx
.Lkw_w:
    cmpl    %r13d, %ebx
    jge     .Lkw_done
    movq    (%r12,%rbx,8), %rdi
    movzbl  (%rdi), %eax
    orb     $32, %al
    subl    $97, %eax
    leaq    row500(%rip), %rcx
    movzbl  (%rcx,%rax), %r10d
    movl    $1, %ecx
.Lkw_c:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lkw_add
    movl    %eax, %edx
    orb     $32, %dl
    movzbl  %dl, %edx
    subl    $97, %edx
    leaq    row500(%rip), %r8
    movzbl  (%r8,%rdx), %eax
    cmpl    %r10d, %eax
    jne     .Lkw_next
    incl    %ecx
    jmp     .Lkw_c
.Lkw_add:
    leaq    out500(%rip), %rax
    movq    (%r12,%rbx,8), %rdx
    movq    %rdx, (%rax,%r15,8)
    incl    %r15d
.Lkw_next:
    incl    %ebx
    jmp     .Lkw_w
.Lkw_done:
    movl    %r15d, (%r14)
    leaq    out500(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findWords, .-findWords

    .section .note.GNU-stack,"",@progbits
