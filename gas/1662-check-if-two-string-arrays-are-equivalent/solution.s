# LeetCode 1662. Check If Two String Arrays are Equivalent
# bool arrayStringsAreEqual(char **word1, int word1Size,
#                           char **word2, int word2Size)
# 把两个字符串数组分别拼接到静态缓冲区，再逐字节比较。
#
# System V AMD64 ABI: rdi = word1, esi = word1Size, rdx = word2, ecx = word2Size

    .text
    .globl  arrayStringsAreEqual
    .type   arrayStringsAreEqual, @function
arrayStringsAreEqual:
    leaq    word1_buffer(%rip), %r8
    xorl    %r9d, %r9d              # output length
    xorl    %r10d, %r10d            # word index

.Lae_outer1:
    cmpl    %esi, %r10d
    jge     .Lae_done1
    movq    (%rdi,%r10,8), %r11
.Lae_inner1:
    movb    (%r11), %al
    testb   %al, %al
    jz      .Lae_next1
    movb    %al, (%r8,%r9)
    incq    %r9
    incq    %r11
    jmp     .Lae_inner1
.Lae_next1:
    incl    %r10d
    jmp     .Lae_outer1
.Lae_done1:
    movb    $0, (%r8,%r9)

    leaq    word2_buffer(%rip), %r8
    xorl    %r9d, %r9d
    xorl    %r10d, %r10d

.Lae_outer2:
    cmpl    %ecx, %r10d
    jge     .Lae_done2
    movq    (%rdx,%r10,8), %r11
.Lae_inner2:
    movb    (%r11), %al
    testb   %al, %al
    jz      .Lae_next2
    movb    %al, (%r8,%r9)
    incq    %r9
    incq    %r11
    jmp     .Lae_inner2
.Lae_next2:
    incl    %r10d
    jmp     .Lae_outer2
.Lae_done2:
    movb    $0, (%r8,%r9)

    leaq    word1_buffer(%rip), %r8
    leaq    word2_buffer(%rip), %r9
.Lae_compare:
    movb    (%r8), %al
    cmpb    (%r9), %al
    jne     .Lae_false
    testb   %al, %al
    jz      .Lae_true
    incq    %r8
    incq    %r9
    jmp     .Lae_compare

.Lae_true:
    movl    $1, %eax
    ret

.Lae_false:
    xorl    %eax, %eax
    ret
    .size   arrayStringsAreEqual, .-arrayStringsAreEqual

    .bss
word1_buffer:
    .zero   1024
word2_buffer:
    .zero   1024

    .section .note.GNU-stack,"",@progbits