# LeetCode 2287. Rearrange Characters to Make Target String
# int rearrangeCharacters(char *s, char *target)
# 统计 s 与 target 中各字母的次数，
# 答案为 target 每个字母所需次数的商的最小值。
#
# System V AMD64 ABI: rdi = s, rsi = target, 返回值 eax

    .text
    .globl  rearrangeCharacters
    .type   rearrangeCharacters, @function
rearrangeCharacters:
    leaq    source_counts(%rip), %r8
    leaq    target_counts(%rip), %r9
    xorl    %ecx, %ecx

.Lrc_zero:
    cmpl    $26, %ecx
    jge     .Lrc_count_s
    movl    $0, (%r8,%rcx,4)
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lrc_zero

.Lrc_count_s:
    xorl    %ecx, %ecx
.Lrc_cs_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lrc_count_t
    movzbl  %al, %edx
    subl    $97, %edx               # 'a'
    incl    (%r8,%rdx,4)
    incl    %ecx
    jmp     .Lrc_cs_loop

.Lrc_count_t:
    xorl    %ecx, %ecx
.Lrc_ct_loop:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Lrc_compute
    movzbl  %al, %edx
    subl    $97, %edx
    incl    (%r9,%rdx,4)
    incl    %ecx
    jmp     .Lrc_ct_loop

.Lrc_compute:
    movl    $0x7fffffff, %r11d      # 最小商
    xorl    %ecx, %ecx
.Lrc_cloop:
    cmpl    $26, %ecx
    jge     .Lrc_done
    movl    (%r9,%rcx,4), %r10d     # target 中该字母的次数
    testl   %r10d, %r10d
    jz      .Lrc_next
    movl    (%r8,%rcx,4), %eax
    xorl    %edx, %edx
    divl    %r10d                   # eax = s_count / target_count
    cmpl    %r11d, %eax
    jge     .Lrc_next
    movl    %eax, %r11d
.Lrc_next:
    incl    %ecx
    jmp     .Lrc_cloop

.Lrc_done:
    movl    %r11d, %eax
    ret
    .size   rearrangeCharacters, .-rearrangeCharacters

    .bss
    .align  4
source_counts:
    .zero   104
target_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits