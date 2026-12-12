# LeetCode 151. Reverse Words in a String
# char *reverseWords(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 从尾部扫：跳过空格、定位单词起止、按顺序写入静态缓冲并在词间补一个空格。

    .bss
    .align  8
rw151:
    .zero   100005

    .text
    .globl  reverseWords
    .type   reverseWords, @function
reverseWords:
    xorl    %ecx, %ecx
.Lrw_sl:
    cmpb    $0, (%rdi,%rcx)
    je      .Lrw_sld
    incl    %ecx
    jmp     .Lrw_sl
.Lrw_sld:
    leaq    rw151(%rip), %r8
    xorl    %r9d, %r9d
    movl    %ecx, %r10d
.Lrw_outer:
    testl   %r10d, %r10d
    jz      .Lrw_fin
    decl    %r10d
    cmpb    $32, (%rdi,%r10)
    je      .Lrw_outer
    movl    %r10d, %r11d
.Lrw_ws:
    testl   %r11d, %r11d
    jz      .Lrw_wstart
    decl    %r11d
    cmpb    $32, (%rdi,%r11)
    jne     .Lrw_ws
    incl    %r11d
.Lrw_wstart:
    testl   %r9d, %r9d
    jz      .Lrw_nosp
    movb    $32, (%r8,%r9)
    incl    %r9d
.Lrw_nosp:
    movl    %r11d, %eax
.Lrw_cp:
    cmpl    %r10d, %eax
    jg      .Lrw_cpd
    movb    (%rdi,%rax), %dl
    movb    %dl, (%r8,%r9)
    incl    %r9d
    incl    %eax
    jmp     .Lrw_cp
.Lrw_cpd:
    movl    %r11d, %r10d
    jmp     .Lrw_outer
.Lrw_fin:
    movb    $0, (%r8,%r9)
    leaq    rw151(%rip), %rax
    ret
    .size   reverseWords, .-reverseWords

    .section .note.GNU-stack,"",@progbits