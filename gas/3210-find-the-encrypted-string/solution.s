# LeetCode 3210. Find the Encrypted String
# char *getEncryptedString(char *s, int k)
# 设 n 为字符串长度，结果第 i 个字符是 s[(i + k) %% n]。
# 结果写入静态缓冲区并补 '\0'。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

    .text
    .globl  getEncryptedString
    .type   getEncryptedString, @function
getEncryptedString:
    leaq    encrypted_buf(%rip), %r8

    xorl    %ecx, %ecx
.Les_len:
    cmpb    $0, (%rdi,%rcx)
    je      .Les_len_done
    incl    %ecx
    jmp     .Les_len

.Les_len_done:
    movl    %ecx, %r10d             # n
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %r10d                   # edx = k %% n
    movl    %edx, %r9d              # shift

    xorl    %ecx, %ecx              # i = 0
.Les_copy:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    je      .Les_done
    movl    %ecx, %edx
    addl    %r9d, %edx              # i + shift
    cmpl    %r10d, %edx
    jl      .Les_no_wrap
    subl    %r10d, %edx
.Les_no_wrap:
    movzbl  (%rdi,%rdx), %eax
    movb    %al, (%r8,%rcx)
    incl    %ecx
    jmp     .Les_copy

.Les_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
    .size   getEncryptedString, .-getEncryptedString

    .bss
encrypted_buf:
    .zero   128

    .section .note.GNU-stack,"",@progbits