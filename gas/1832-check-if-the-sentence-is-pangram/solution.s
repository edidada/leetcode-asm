# LeetCode 1832. Check if the Sentence Is Pangram
# bool checkIfPangram(char *sentence)
# 统计 26 个字母是否都出现过。
#
# System V AMD64 ABI: rdi = sentence, 返回值 al

    .text
    .globl  checkIfPangram
    .type   checkIfPangram, @function
checkIfPangram:
    leaq    pangram_table(%rip), %r8
    xorl    %ecx, %ecx
.Lcp_zero:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lcp_zero

.Lcp_scan:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lcp_verify
    subl    $97, %eax               # 'a'
    movl    $1, (%r8,%rax,4)
    incq    %rdi
    jmp     .Lcp_scan

.Lcp_verify:
    xorl    %ecx, %ecx
.Lcp_check:
    cmpl    $0, (%r8,%rcx,4)
    je      .Lcp_false
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lcp_check

    movl    $1, %eax
    ret

.Lcp_false:
    xorl    %eax, %eax
    ret
    .size   checkIfPangram, .-checkIfPangram

    .bss
    .align  4
pangram_table:
    .zero   104

    .section .note.GNU-stack,"",@progbits