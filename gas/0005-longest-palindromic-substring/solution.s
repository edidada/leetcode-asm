# LeetCode 5. Longest Palindromic Substring
# char *longestPalindrome(char *s)
#
# 中心扩展：对每个中心（奇数 i,i；偶数 i,i+1）向两侧扩散，
# 记录最长回文的起点与长度（只在严格更长时更新，等价于「最早出现的最长」）。
# 结果拷进 .bss 静态缓冲（s.length <= 1000）。
#
# System V AMD64 ABI: rdi = s

    .bss
    .align 8
.Llp_buf:
    .zero 1024

    .text
    .globl longestPalindrome
    .type longestPalindrome, @function
longestPalindrome:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    xorl    %r13d, %r13d            # len
.Llen:
    cmpb    $0, (%r12,%r13)
    je      .Llen_done
    incl    %r13d
    jmp     .Llen
.Llen_done:
    xorl    %r14d, %r14d            # best start
    xorl    %ebx, %ebx              # best len
    testl   %r13d, %r13d
    je      .Lcopy
    movl    $1, %ebx

    xorl    %r8d, %r8d              # center
.Lcenter:
    cmpl    %r13d, %r8d
    jge     .Lcopy
    movl    %r8d, %r9d              # 奇数中心
    movl    %r8d, %r10d
    call    .Lexpand
    movl    %r8d, %r9d              # 偶数中心
    movl    %r8d, %r10d
    incl    %r10d
    call    .Lexpand
    incl    %r8d
    jmp     .Lcenter

# r9d = l, r10d = r；更新 best start(r14d)/best len(ebx)。clobber rax,rcx,rdx
.Lexpand:
    cmpl    $0, %r9d
    jl      .Lex_done
    cmpl    %r13d, %r10d
    jge     .Lex_done
    movslq  %r9d, %rax
    movzbl  (%r12,%rax,1), %ecx
    movslq  %r10d, %rax
    movzbl  (%r12,%rax,1), %edx
    cmpl    %edx, %ecx
    jne     .Lex_done
    decl    %r9d
    incl    %r10d
    jmp     .Lexpand
.Lex_done:
    movl    %r9d, %eax
    incl    %eax                    # start = l + 1
    movl    %r10d, %ecx
    subl    %r9d, %ecx
    decl    %ecx                    # len = r - l - 1
    cmpl    %ebx, %ecx
    jle     .Lex_ret
    movl    %ecx, %ebx
    movl    %eax, %r14d
.Lex_ret:
    ret

.Lcopy:
    leaq    .Llp_buf(%rip), %r15
    xorl    %ecx, %ecx
.Lcp:
    cmpl    %ebx, %ecx
    jge     .Lcp_done
    movslq  %r14d, %rax
    addq    %rcx, %rax
    movzbl  (%r12,%rax,1), %edx
    movslq  %ecx, %rax
    movb    %dl, (%r15,%rax,1)
    incl    %ecx
    jmp     .Lcp
.Lcp_done:
    movslq  %ebx, %rax
    movb    $0, (%r15,%rax,1)

    movq    %r15, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size longestPalindrome, .-longestPalindrome

    .section .note.GNU-stack,"",@progbits
