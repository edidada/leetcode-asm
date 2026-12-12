# LeetCode 799. Champagne Tower
# double champagneTower(int poured, int query_row, int query_glass)
#
# 逐行模拟：每杯容量 1，多余部分均分给下面两个杯子。
#
# System V AMD64 ABI: edi = poured, esi = query_row, edx = query_glass,
#                     返回值 xmm0

    .text
    .globl  champagneTower
    .type   champagneTower, @function
champagneTower:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %edi, %r12d             # poured
    movl    %esi, %r13d             # query_row
    movl    %edx, %r14d             # query_glass

    leaq    cur(%rip), %rdi
    xorq    %rax, %rax
    movl    $202, %ecx
.Lct_clr:
    movq    %rax, (%rdi)
    addq    $8, %rdi
    decl    %ecx
    jnz     .Lct_clr

    cvtsi2sdl %r12d, %xmm0
    movsd   %xmm0, cur(%rip)

    xorl    %ebx, %ebx              # 行号
.Lct_row:
    cmpl    %r13d, %ebx
    jge     .Lct_answer
    # 把 cur 分给 nxt
    leaq    nxt(%rip), %rdi
    xorq    %rax, %rax
    movl    $101, %ecx
.Lct_clr2:
    movq    %rax, (%rdi)
    addq    $8, %rdi
    decl    %ecx
    jnz     .Lct_clr2

    xorl    %r15d, %r15d
.Lct_cup:
    cmpl    %ebx, %r15d
    jg      .Lct_row_done
    leaq    cur(%rip), %rax
    movslq  %r15d, %rcx
    movsd   (%rax,%rcx,8), %xmm0
    movsd   one(%rip), %xmm1
    subsd   %xmm1, %xmm0
    xorpd   %xmm2, %xmm2
    comisd  %xmm2, %xmm0
    jbe     .Lct_cup_next
    movsd   half(%rip), %xmm3
    mulsd   %xmm3, %xmm0            # 一半
    leaq    nxt(%rip), %rax
    movslq  %r15d, %rcx
    movsd   (%rax,%rcx,8), %xmm4
    addsd   %xmm0, %xmm4
    movsd   %xmm4, (%rax,%rcx,8)
    movsd   8(%rax,%rcx,8), %xmm4
    addsd   %xmm0, %xmm4
    movsd   %xmm4, 8(%rax,%rcx,8)
.Lct_cup_next:
    incl    %r15d
    jmp     .Lct_cup
.Lct_row_done:
    # cur = nxt
    leaq    nxt(%rip), %rsi
    leaq    cur(%rip), %rdi
    movl    $101, %ecx
.Lct_sw:
    movq    (%rsi), %rax
    movq    %rax, (%rdi)
    addq    $8, %rsi
    addq    $8, %rdi
    decl    %ecx
    jnz     .Lct_sw
    incl    %ebx
    jmp     .Lct_row

.Lct_answer:
    leaq    cur(%rip), %rax
    movslq  %r14d, %rcx
    movsd   (%rax,%rcx,8), %xmm0
    movsd   one(%rip), %xmm1
    comisd  %xmm1, %xmm0
    jbe     .Lct_out
    movapd  %xmm1, %xmm0
.Lct_out:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   champagneTower, .-champagneTower

    .section .rodata
    .align  8
one:
    .quad   0x3FF0000000000000
half:
    .quad   0x3FE0000000000000

    .bss
    .align  8
cur:
    .zero   808
nxt:
    .zero   808

    .section .note.GNU-stack,"",@progbits
