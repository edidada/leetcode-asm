# LeetCode 3042. Count Prefix and Suffix Pairs I
# int countPrefixSuffixPairs(char **words, int wordsSize)
# 枚举所有 i < j，检查 words[i] 同时是 words[j] 的前缀和后缀。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

    .text
# 判断 pattern 是否同时是 word 的前缀和后缀：rdi = pattern, rsi = word
.Lis_prefix_suffix:
    xorl    %ecx, %ecx
.Li_len_pattern:
    cmpb    $0, (%rdi,%rcx)
    je      .Li_pattern_len
    incl    %ecx
    jmp     .Li_len_pattern
.Li_pattern_len:
    xorl    %edx, %edx
.Li_len_word:
    cmpb    $0, (%rsi,%rdx)
    je      .Li_word_len
    incl    %edx
    jmp     .Li_len_word
.Li_word_len:
    cmpl    %edx, %ecx
    jg      .Li_no

    # 比较前缀
    xorl    %r8d, %r8d
.Li_prefix:
    cmpl    %ecx, %r8d
    jge     .Li_suffix_setup
    movzbl  (%rdi,%r8), %eax
    cmpb    (%rsi,%r8), %al
    jne     .Li_no
    incl    %r8d
    jmp     .Li_prefix

.Li_suffix_setup:
    movl    %edx, %r9d
    subl    %ecx, %r9d              # 后缀起始偏移
    xorl    %r8d, %r8d
.Li_suffix:
    cmpl    %ecx, %r8d
    jge     .Li_yes
    movzbl  (%rdi,%r8), %eax
    leal    (%r9,%r8), %r10d
    cmpb    (%rsi,%r10), %al
    jne     .Li_no
    incl    %r8d
    jmp     .Li_suffix

.Li_yes:
    movl    $1, %eax
    ret
.Li_no:
    xorl    %eax, %eax
    ret

    .globl  countPrefixSuffixPairs
    .type   countPrefixSuffixPairs, @function
countPrefixSuffixPairs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # words
    movl    %esi, %r13d             # wordsSize
    xorl    %r14d, %r14d            # count
    xorl    %ebx, %ebx              # i = 0

.Lcps_outer:
    cmpl    %r13d, %ebx
    jge     .Lcps_done
    leal    1(%rbx), %r15d          # j = i + 1

.Lcps_inner:
    cmpl    %r13d, %r15d
    jge     .Lcps_next_i
    movq    (%r12,%rbx,8), %rdi
    movq    (%r12,%r15,8), %rsi
    call    .Lis_prefix_suffix
    addl    %eax, %r14d
    incl    %r15d
    jmp     .Lcps_inner

.Lcps_next_i:
    incl    %ebx
    jmp     .Lcps_outer

.Lcps_done:
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countPrefixSuffixPairs, .-countPrefixSuffixPairs

    .section .note.GNU-stack,"",@progbits