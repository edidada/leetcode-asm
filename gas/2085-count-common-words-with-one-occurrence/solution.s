# LeetCode 2085. Count Common Words With One Occurrence
# int countWords(char **words1, int words1Size, char **words2, int words2Size)
# 对 words1 中的每个单词，分别统计它在两个数组里出现的次数；
# 当两个次数都恰好为 1 时计入答案。
#
# System V AMD64 ABI: rdi = words1, esi = words1Size,
#                     rdx = words2, ecx = words2Size, 返回值 eax

    .text
    .globl  countWords
    .type   countWords, @function
countWords:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # words1
    movl    %esi, %r13d             # words1Size
    movq    %rdx, %r14              # words2
    movl    %ecx, %r15d             # words2Size
    xorl    %ebx, %ebx              # 答案
    xorl    %r8d, %r8d              # i

.Lcw_outer:
    cmpl    %r13d, %r8d
    jge     .Lcw_done
    xorl    %r9d, %r9d              # 在 words1 中的出现次数
    xorl    %r10d, %r10d
.Lcw_c1:
    cmpl    %r13d, %r10d
    jge     .Lcw_c1_done
    movq    (%r12,%r10,8), %rdi
    movq    (%r12,%r8,8), %rsi
    call    .Lstr_eq
    addl    %eax, %r9d
    incl    %r10d
    jmp     .Lcw_c1
.Lcw_c1_done:
    cmpl    $1, %r9d
    jne     .Lcw_next
    xorl    %r9d, %r9d              # 在 words2 中的出现次数
    xorl    %r10d, %r10d
.Lcw_c2:
    cmpl    %r15d, %r10d
    jge     .Lcw_c2_done
    movq    (%r14,%r10,8), %rdi
    movq    (%r12,%r8,8), %rsi
    call    .Lstr_eq
    addl    %eax, %r9d
    incl    %r10d
    jmp     .Lcw_c2
.Lcw_c2_done:
    cmpl    $1, %r9d
    jne     .Lcw_next
    incl    %ebx
.Lcw_next:
    incl    %r8d
    jmp     .Lcw_outer

.Lcw_done:
    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countWords, .-countWords

# 字符串相等返回 1，否则 0；rdi = a, rsi = b
.Lstr_eq:
.Lse_loop:
    movb    (%rdi), %al
    movb    (%rsi), %dl
    cmpb    %dl, %al
    jne     .Lse_no
    testb   %al, %al
    jz      .Lse_eq
    incq    %rdi
    incq    %rsi
    jmp     .Lse_loop
.Lse_no:
    xorl    %eax, %eax
    ret
.Lse_eq:
    movl    $1, %eax
    ret

    .section .note.GNU-stack,"",@progbits