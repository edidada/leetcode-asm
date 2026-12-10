# LeetCode 1309. Decrypt String from Alphabet to Integer Mapping
# char *freqAlphabets(char *s)
# 若 s[i+1] 存在且 s[i+2] == '#'，则取两位数字，否则取一位数字；
# 数字 1..26 映射到 'a'..'z'。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  freqAlphabets
    .type   freqAlphabets, @function
freqAlphabets:
    leaq    freq_alphabet_buffer(%rip), %r8
    xorl    %ecx, %ecx              # 输入下标
    xorl    %edx, %edx              # 输出下标

.Lfa_loop:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lfa_done

    movzbl  1(%rdi,%rcx), %r9d
    testl   %r9d, %r9d
    jz      .Lfa_single
    movzbl  2(%rdi,%rcx), %r10d
    cmpl    $35, %r10d              # '#'
    jne     .Lfa_single

    # 两位数字
    subl    $48, %eax
    imull   $10, %eax, %eax
    subl    $48, %r9d
    addl    %r9d, %eax
    addl    $96, %eax               # 'a' - 1
    movb    %al, (%r8,%rdx)
    addl    $3, %ecx
    incl    %edx
    jmp     .Lfa_loop

.Lfa_single:
    subl    $48, %eax
    addl    $96, %eax               # 'a' - 1
    movb    %al, (%r8,%rdx)
    incl    %ecx
    incl    %edx
    jmp     .Lfa_loop

.Lfa_done:
    movb    $0, (%r8,%rdx)
    movq    %r8, %rax
    ret
    .size   freqAlphabets, .-freqAlphabets

    .bss
freq_alphabet_buffer:
    .zero   4096

    .section .note.GNU-stack,"",@progbits