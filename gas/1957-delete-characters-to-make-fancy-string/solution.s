# LeetCode 1957. Delete Characters to Make Fancy String
# char *makeFancyString(char *s)
# 逐字符拷贝到静态缓冲区，若当前字符与已写入的最后两个字符相同则跳过。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  makeFancyString
    .type   makeFancyString, @function
makeFancyString:
    leaq    fancy_buffer(%rip), %r8
    xorl    %ecx, %ecx              # 输出长度

.Lmf_loop:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Lmf_done
    cmpl    $2, %ecx
    jb      .Lmf_copy
    cmpb    %al, -1(%r8,%rcx)
    jne     .Lmf_copy
    cmpb    %al, -2(%r8,%rcx)
    je      .Lmf_skip

.Lmf_copy:
    movb    %al, (%r8,%rcx)
    incl    %ecx
.Lmf_skip:
    incq    %rdi
    jmp     .Lmf_loop

.Lmf_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
    .size   makeFancyString, .-makeFancyString

    .bss
fancy_buffer:
    .zero   100005

    .section .note.GNU-stack,"",@progbits