# LeetCode 1930. Unique Length-3 Palindromic Subsequences
# int countPalindromicSubsequence(char *s)
# 对每个字符 c，记录它第一次和最后一次出现的下标。若两者之间存在若干
# 不同字符，则每个不同字符 d 都对应唯一的回文 d（两端为 c），
# 用位掩码统计中间出现过的字符种类数并累加。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  countPalindromicSubsequence
    .type   countPalindromicSubsequence, @function
countPalindromicSubsequence:
    pushq   %r14
    pushq   %r15
    subq    $208, %rsp              # first[26] + last[26]

    movq    %rsp, %r8               # first
    leaq    104(%rsp), %r9          # last
    movl    $26, %ecx
    movl    $-1, %eax
.Lcp_init:
    movl    %eax, -4(%r8,%rcx,4)
    movl    %eax, -4(%r9,%rcx,4)
    decl    %ecx
    jnz     .Lcp_init

    # 记录每个字符的首次与末次出现
    xorl    %ecx, %ecx
.Lcp_scan:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lcp_scan_done
    subl    $97, %eax               # 'a'
    cmpl    $-1, (%r8,%rax,4)
    jne     .Lcp_set_last
    movl    %ecx, (%r8,%rax,4)
.Lcp_set_last:
    movl    %ecx, (%r9,%rax,4)
    incl    %ecx
    jmp     .Lcp_scan

.Lcp_scan_done:
    xorl    %r14d, %r14d            # 总数
    xorl    %r15d, %r15d            # 字符 c
.Lcp_outer:
    cmpl    $26, %r15d
    jge     .Lcp_done
    movl    (%r8,%r15,4), %eax
    testl   %eax, %eax
    js      .Lcp_next_c
    movl    (%r9,%r15,4), %edx
    cmpl    %eax, %edx
    jle     .Lcp_next_c

    xorl    %r11d, %r11d            # 中间字符位掩码
    leal    1(%rax), %ecx
.Lcp_inner:
    cmpl    %edx, %ecx
    jge     .Lcp_count
    movzbl  (%rdi,%rcx), %eax
    subl    $97, %eax
    btsl    %eax, %r11d
    incl    %ecx
    jmp     .Lcp_inner

.Lcp_count:
    xorl    %eax, %eax
.Lcp_pop:
    testl   %r11d, %r11d
    jz      .Lcp_pop_done
    movl    %r11d, %edx
    decl    %edx
    andl    %edx, %r11d
    incl    %eax
    jmp     .Lcp_pop
.Lcp_pop_done:
    addl    %eax, %r14d
.Lcp_next_c:
    incl    %r15d
    jmp     .Lcp_outer

.Lcp_done:
    movl    %r14d, %eax
    addq    $208, %rsp
    popq    %r15
    popq    %r14
    ret
    .size   countPalindromicSubsequence, .-countPalindromicSubsequence

    .section .note.GNU-stack,"",@progbits