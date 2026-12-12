# LeetCode 804. Unique Morse Code Words
# int uniqueMorseRepresentations(char **words, int wordsSize)
# 把每个单词翻译成摩斯串，与已收集的串逐一比较，只统计新出现的。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 eax

    .section .rodata
# 每个字母固定 5 字节（摩斯串 + 0 填充），避免 .rodata 里放绝对地址
morse_codes:
    .byte   '.','-',0,0,0
    .byte   '-','.','.','.',0
    .byte   '-','.','-','.',0
    .byte   '-','.','.',0,0
    .byte   '.',0,0,0,0
    .byte   '.','.','-','.',0
    .byte   '-','-','.',0,0
    .byte   '.','.','.','.',0
    .byte   '.','.',0,0,0
    .byte   '.','-','-','-',0
    .byte   '-','.','-',0,0
    .byte   '.','-','.','.',0
    .byte   '-','-',0,0,0
    .byte   '-','.',0,0,0
    .byte   '-','-','-',0,0
    .byte   '.','-','-','.',0
    .byte   '-','-','.','-',0
    .byte   '.','-','.',0,0
    .byte   '.','.','.',0,0
    .byte   '-',0,0,0,0
    .byte   '.','.','-',0,0
    .byte   '.','.','.','-',0
    .byte   '.','-','-',0,0
    .byte   '-','.','.','-',0
    .byte   '-','.','-','-',0
    .byte   '-','-','.','.',0

    .text
    .globl  uniqueMorseRepresentations
    .type   uniqueMorseRepresentations, @function
uniqueMorseRepresentations:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # words
    movl    %esi, %r13d             # n
    leaq    uw_list(%rip), %r14
    leaq    uw_pool(%rip), %r15
    xorl    %ebp, %ebp              # i
    xorl    %r10d, %r10d            # 唯一计数
.Lum_outer:
    cmpl    %r13d, %ebp
    jge     .Lum_done
    movslq  %ebp, %rax
    movq    (%r12,%rax,8), %rdi     # word
    movq    %r15, %rbx              # 译码串起点
    movq    %r15, %r9               # 写入位置
.Lum_wcpy:
    movzbl  (%rdi), %eax
    testl   %eax, %eax
    jz      .Lum_wcend
    subl    $97, %eax               # 'a'
    imull   $5, %eax
    leaq    morse_codes(%rip), %rsi
    addq    %rax, %rsi
.Lum_mch:
    movzbl  (%rsi), %eax
    testl   %eax, %eax
    jz      .Lum_mchend
    movb    %al, (%r9)
    incq    %r9
    incq    %rsi
    jmp     .Lum_mch
.Lum_mchend:
    incq    %rdi
    jmp     .Lum_wcpy
.Lum_wcend:
    movb    $0, (%r9)
    leaq    1(%r9), %rax
    movq    %rax, %r15
    xorl    %ecx, %ecx
.Lum_dup:
    cmpl    %r10d, %ecx
    jge     .Lum_newone
    movslq  %ecx, %rax
    movq    (%r14,%rax,8), %rdi
    movq    %rbx, %rsi
    call    .Lum_zstrcmp
    testl   %eax, %eax
    jnz     .Lum_next
    incl    %ecx
    jmp     .Lum_dup
.Lum_newone:
    movslq  %r10d, %rax
    movq    %rbx, (%r14,%rax,8)
    incl    %r10d
.Lum_next:
    incl    %ebp
    jmp     .Lum_outer
.Lum_done:
    movl    %r10d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   uniqueMorseRepresentations, .-uniqueMorseRepresentations

# zstrcmp：rsi 与 rdi 比较，相等返回 1，否则 0（只破坏 eax/edx/rsi/rdi）
.Lum_zstrcmp:
.Lum_zc:
    movzbl  (%rsi), %eax
    movzbl  (%rdi), %edx
    cmpl    %edx, %eax
    jne     .Lum_zno
    testl   %eax, %eax
    jz      .Lum_zyes
    incq    %rsi
    incq    %rdi
    jmp     .Lum_zc
.Lum_zyes:
    movl    $1, %eax
    ret
.Lum_zno:
    xorl    %eax, %eax
    ret

    .bss
    .align  8
uw_list:
    .zero   1600
uw_pool:
    .zero   8000

    .section .note.GNU-stack,"",@progbits
