# LeetCode 3138. Minimum Length of Anagram Concatenation
# int minAnagramLength(char *s)
# s 由若干长度相同的字符串（互为变位词）拼接而成。
# 枚举长度 L（必须整除 n），依次比较每个长度为 L 的块的字符计数。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minAnagramLength
    .type   minAnagramLength, @function
minAnagramLength:
    xorl    %r8d, %r8d              # n = strlen(s)
.Lmal_len:
    cmpb    $0, (%rdi,%r8)
    je      .Lmal_len_done
    incl    %r8d
    jmp     .Lmal_len
.Lmal_len_done:
    movl    $1, %r9d                # L = 1
.Lmal_L:
    cmpl    %r8d, %r9d
    jg      .Lmal_return_n
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %r9d
    testl   %edx, %edx              # n % L == 0 ?
    jnz     .Lmal_nextL
    leaq    anag_cnt0(%rip), %r10
    leaq    anag_cnt(%rip), %r11
    xorl    %ecx, %ecx
.Lmal_c0:
    cmpl    $26, %ecx
    jge     .Lmal_count_first
    movl    $0, (%r10,%rcx,4)
    incl    %ecx
    jmp     .Lmal_c0
.Lmal_count_first:
    xorl    %ecx, %ecx
.Lmal_cf:
    cmpl    %r9d, %ecx
    jge     .Lmal_blocks_init
    movzbl  (%rdi,%rcx), %eax
    subl    $97, %eax               # 'a'
    incl    (%r10,%rax,4)
    incl    %ecx
    jmp     .Lmal_cf
.Lmal_blocks_init:
    movl    %r9d, %edx              # 当前块起点
.Lmal_block:
    cmpl    %r8d, %edx
    jge     .Lmal_found
    xorl    %ecx, %ecx
.Lmal_cc:
    cmpl    $26, %ecx
    jge     .Lmal_count_block
    movl    $0, (%r11,%rcx,4)
    incl    %ecx
    jmp     .Lmal_cc
.Lmal_count_block:
    xorl    %ecx, %ecx
.Lmal_cb:
    cmpl    %r9d, %ecx
    jge     .Lmal_compare
    leal    (%rdx,%rcx), %eax
    movzbl  (%rdi,%rax), %eax
    subl    $97, %eax
    incl    (%r11,%rax,4)
    incl    %ecx
    jmp     .Lmal_cb
.Lmal_compare:
    xorl    %ecx, %ecx
.Lmal_cmp_loop:
    cmpl    $26, %ecx
    jge     .Lmal_block_ok
    movl    (%r10,%rcx,4), %eax
    cmpl    (%r11,%rcx,4), %eax
    jne     .Lmal_nextL
    incl    %ecx
    jmp     .Lmal_cmp_loop
.Lmal_block_ok:
    addl    %r9d, %edx
    jmp     .Lmal_block
.Lmal_found:
    movl    %r9d, %eax
    ret
.Lmal_nextL:
    incl    %r9d
    jmp     .Lmal_L
.Lmal_return_n:
    movl    %r8d, %eax
    ret
    .size   minAnagramLength, .-minAnagramLength

    .bss
    .align  4
anag_cnt0:
    .zero   104
anag_cnt:
    .zero   104

    .section .note.GNU-stack,"",@progbits