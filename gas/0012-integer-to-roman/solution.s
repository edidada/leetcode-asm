# LeetCode 12. Integer to Roman
# char *intToRoman(int num)
#
# 13 个「数值-符号」对按降序贪心：能减就减，并把对应符号（1 或 2 个字符）
# 追加进静态缓冲区。Max 3999 -> 15 个字符，缓冲区 32 字节足够。
#
# System V AMD64 ABI: rdi = num

    .section .rodata
ro_vals: .long 1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1
# 'M'0 'C''M' 'D'0 'C''D' 'C'0 'X''C' 'L'0 'X''L' 'X'0 'I''X' 'V'0 'I''V' 'I'0
ro_syms: .byte 77, 0, 67, 77, 68, 0, 67, 68, 67, 0, 88, 67
         .byte 76, 0, 88, 76, 88, 0, 73, 88, 86, 0, 73, 86, 73, 0
ro_len:  .byte 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1, 2, 1

    .bss
ro_buf: .space 32

    .text
    .globl intToRoman
    .type intToRoman, @function
intToRoman:
    pushq   %rbx

    leaq    ro_buf(%rip), %r8
    xorl    %ecx, %ecx              # 输出下标
    movl    %edi, %eax              # num
    leaq    ro_vals(%rip), %r11
    leaq    ro_syms(%rip), %rsi
    leaq    ro_len(%rip), %rdi
    xorl    %r9d, %r9d              # 表下标
.Lir_outer:
    cmpl    $13, %r9d
    jge     .Lir_done
    movl    (%r11,%r9,4), %r10d
.Lir_inner:
    cmpl    %r10d, %eax
    jl      .Lir_next
    subl    %r10d, %eax
    leaq    (%rsi,%r9,2), %rbx
    movb    (%rbx), %dl
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    cmpb    $1, (%rdi,%r9)
    je      .Lir_inner
    movb    1(%rbx), %dl
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    jmp     .Lir_inner
.Lir_next:
    incl    %r9d
    jmp     .Lir_outer
.Lir_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    popq    %rbx
    ret
    .size intToRoman, .-intToRoman

    .section .note.GNU-stack,"",@progbits
