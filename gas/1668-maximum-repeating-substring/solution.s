# LeetCode 1668. Maximum Repeating Substring
# int maxRepeating(char *sequence, char *word)
# 对每个起点尝试匹配 word，并统计能连续重复多少次，取最大值。
#
# System V AMD64 ABI: rdi = sequence, rsi = word, 返回值 eax

    .text
    .globl  maxRepeating
    .type   maxRepeating, @function
maxRepeating:
    xorl    %r8d, %r8d
.Lmr_len_word:
    cmpb    $0, (%rsi,%r8)
    je      .Lmr_have_len
    incl    %r8d
    jmp     .Lmr_len_word
.Lmr_have_len:
    testl   %r8d, %r8d
    jz      .Lmr_zero

    xorl    %r9d, %r9d              # 起点
    xorl    %r10d, %r10d            # 最大重复次数
.Lmr_outer:
    cmpb    $0, (%rdi,%r9)
    je      .Lmr_done
    movl    %r9d, %r11d             # 当前候选位置
    xorl    %ecx, %ecx              # 连续匹配次数
.Lmr_try:
    xorl    %edx, %edx              # word 内下标
.Lmr_compare:
    cmpl    %r8d, %edx
    jge     .Lmr_matched
    movl    %r11d, %eax
    addl    %edx, %eax
    movzbl  (%rdi,%rax), %eax
    cmpb    (%rsi,%rdx), %al
    jne     .Lmr_no_match
    incl    %edx
    jmp     .Lmr_compare
.Lmr_matched:
    incl    %ecx
    addl    %r8d, %r11d
    jmp     .Lmr_try
.Lmr_no_match:
    cmpl    %r10d, %ecx
    jle     .Lmr_next
    movl    %ecx, %r10d
.Lmr_next:
    incl    %r9d
    jmp     .Lmr_outer
.Lmr_done:
    movl    %r10d, %eax
    ret
.Lmr_zero:
    xorl    %eax, %eax
    ret
    .size   maxRepeating, .-maxRepeating

    .section .note.GNU-stack,"",@progbits