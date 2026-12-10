# LeetCode 1638. Count Substrings That Differ by One Character
# int countSubstrings(char *s, char *t)
# 枚举 s、t 的起始位置，从中心向右扩展，统计恰好有一个字符不同的子串。
#
# System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

    .text
    .globl  countSubstrings
    .type   countSubstrings, @function
countSubstrings:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movq    %rsi, %r13              # t

    xorl    %r14d, %r14d
.Lcs_len_s:
    cmpb    $0, (%r12,%r14)
    je      .Lcs_len_s_done
    incl    %r14d
    jmp     .Lcs_len_s

.Lcs_len_s_done:
    xorl    %r15d, %r15d
.Lcs_len_t:
    cmpb    $0, (%r13,%r15)
    je      .Lcs_len_t_done
    incl    %r15d
    jmp     .Lcs_len_t

.Lcs_len_t_done:
    xorl    %ebx, %ebx              # 答案
    xorl    %ecx, %ecx              # i
.Lcs_outer_i:
    cmpl    %r14d, %ecx
    jge     .Lcs_done
    xorl    %edx, %edx              # j
.Lcs_outer_j:
    cmpl    %r15d, %edx
    jge     .Lcs_next_i
    xorl    %r8d, %r8d              # 扩展长度 k
    xorl    %r9d, %r9d              # 不同字符数
.Lcs_inner:
    movl    %ecx, %esi
    addl    %r8d, %esi
    cmpl    %r14d, %esi
    jge     .Lcs_next_j
    movl    %edx, %edi
    addl    %r8d, %edi
    cmpl    %r15d, %edi
    jge     .Lcs_next_j

    movzbl  (%r12,%rsi), %eax
    movzbl  (%r13,%rdi), %r11d
    cmpl    %r11d, %eax
    je      .Lcs_same
    incl    %r9d
.Lcs_same:
    cmpl    $1, %r9d
    je      .Lcs_count
    jg      .Lcs_next_j
    jmp     .Lcs_advance
.Lcs_count:
    incl    %ebx
.Lcs_advance:
    incl    %r8d
    jmp     .Lcs_inner

.Lcs_next_j:
    incl    %edx
    jmp     .Lcs_outer_j
.Lcs_next_i:
    incl    %ecx
    jmp     .Lcs_outer_i

.Lcs_done:
    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countSubstrings, .-countSubstrings

    .section .note.GNU-stack,"",@progbits