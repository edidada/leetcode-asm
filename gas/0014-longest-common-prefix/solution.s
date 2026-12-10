# LeetCode 14. Longest Common Prefix
# char *longestCommonPrefix(char **strs, int strsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = strs, esi = strsSize, 返回值 rax
# 以首串为候选前缀，逐串逐字符缩短

    .text
    .globl  longestCommonPrefix
    .type   longestCommonPrefix, @function
longestCommonPrefix:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # strs
    movl    %esi, %r12d             # strsSize
    leaq    lcp_buffer(%rip), %r13  # 静态结果缓冲区
    testl   %r12d, %r12d
    jle     .Llcp_empty
    movq    (%rbx), %r14            # strs[0]
    xorl    %ecx, %ecx              # prefix 长度
.Llcp_copy:
    movb    (%r14,%rcx), %al
    testb   %al, %al
    jz      .Llcp_copied
    movb    %al, (%r13,%rcx)
    incl    %ecx
    cmpl    $255, %ecx
    jb      .Llcp_copy
.Llcp_copied:
    movb    $0, (%r13,%rcx)
    movl    $1, %r15d               # i = 1
.Llcp_outer:
    cmpl    %r12d, %r15d
    jge     .Llcp_done
    movq    (%rbx,%r15,8), %r14     # strs[i]
    xorl    %edx, %edx              # j = 0
.Llcp_inner:
    cmpl    %ecx, %edx
    jge     .Llcp_truncate
    movb    (%r13,%rdx), %al
    cmpb    (%r14,%rdx), %al
    jne     .Llcp_truncate
    incl    %edx
    jmp     .Llcp_inner
.Llcp_truncate:
    movl    %edx, %ecx
    movb    $0, (%r13,%rcx)
    testl   %ecx, %ecx
    jz      .Llcp_done
    incl    %r15d
    jmp     .Llcp_outer
.Llcp_done:
    movq    %r13, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Llcp_empty:
    movb    $0, (%r13)
    movq    %r13, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   longestCommonPrefix, .-longestCommonPrefix

    .bss
lcp_buffer:
    .zero   256

    .section .note.GNU-stack,"",@progbits