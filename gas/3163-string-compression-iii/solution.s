# LeetCode 3163. String Compression III
# char *compressedString(char *word)
# 按连续相同字符分段，每段最多 9 个字符，输出「计数 + 字符」。
# 结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = word, 返回值 rax

    .text
    .globl  compressedString
    .type   compressedString, @function
compressedString:
    leaq    cs_buf(%rip), %r8
    xorl    %ecx, %ecx              # 输入下标
    xorl    %edx, %edx              # 输出下标
.Lcs_outer:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    je      .Lcs_done
    movl    %eax, %r9d              # 当前字符
    xorl    %r10d, %r10d            # 本段计数
.Lcs_inner:
    cmpl    $9, %r10d
    jge     .Lcs_emit
    movzbl  (%rdi,%rcx), %eax
    cmpl    %r9d, %eax
    jne     .Lcs_emit
    incl    %r10d
    incl    %ecx
    jmp     .Lcs_inner
.Lcs_emit:
    leal    48(%r10), %eax          # '0'
    movb    %al, (%r8,%rdx)
    incl    %edx
    movb    %r9b, (%r8,%rdx)
    incl    %edx
    jmp     .Lcs_outer
.Lcs_done:
    movb    $0, (%r8,%rdx)
    movq    %r8, %rax
    ret
    .size   compressedString, .-compressedString

    .bss
cs_buf:
    .zero   200005

    .section .note.GNU-stack,"",@progbits