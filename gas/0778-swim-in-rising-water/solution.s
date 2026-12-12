# LeetCode 778. Swim in Rising Water
# int swimInWater(int **grid, int gridSize, int *gridColSize)
#
# 二分答案 t：BFS 判断只走高度 <= t 的格子能否从 (0,0) 到 (n-1,n-1)。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 eax

    .text
    .globl  swimInWater
    .type   swimInWater, @function
swimInWater:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    (%rdx), %r13d
    movl    %r12d, %eax
    imull   %r13d, %eax
    movl    %eax, %r14d

    xorl    %r15d, %r15d
    movl    %r14d, %ebp
    decl    %ebp
.Lsw_bs:
    cmpl    %ebp, %r15d
    jge     .Lsw_done
    leal    (%r15,%rbp), %eax
    shrl    $1, %eax
    movl    %eax, g_mid(%rip)
    movl    %eax, %edi
    call    .Lsw_reach
    movl    g_mid(%rip), %ecx
    testl   %eax, %eax
    jz      .Lsw_raise
    movl    %ecx, %ebp
    jmp     .Lsw_bs
.Lsw_raise:
    leal    1(%rcx), %r15d
    jmp     .Lsw_bs
.Lsw_done:
    movl    %r15d, %eax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   swimInWater, .-swimInWater

# reach(edi = t) -> eax；使用 rbx/r12d/r13d/r14d
.Lsw_reach:
    pushq   %r15
    movl    %edi, g_t(%rip)
    leaq    g_vis(%rip), %rdi
    xorl    %eax, %eax
    movl    %r14d, %ecx
    cld
    rep stosb

    movq    (%rbx), %rsi
    movl    (%rsi), %eax
    cmpl    g_t(%rip), %eax
    jg      .Lsw_fail
    movb    $1, g_vis(%rip)
    leaq    g_q(%rip), %rsi
    movl    $0, (%rsi)
    movl    $0, g_head(%rip)
    movl    $1, g_tail(%rip)

.Lsw_rl:
    movl    g_head(%rip), %eax
    cmpl    g_tail(%rip), %eax
    jge     .Lsw_fail
    leaq    g_q(%rip), %rsi
    movslq  %eax, %rcx
    movl    (%rsi,%rcx,4), %eax
    incl    g_head(%rip)
    movl    %r14d, %ecx
    decl    %ecx
    cmpl    %ecx, %eax
    je      .Lsw_ok

    movl    %eax, g_idx(%rip)
    xorl    %edx, %edx
    divl    %r13d
    movl    %eax, g_row(%rip)
    movl    %edx, g_col(%rip)
    movl    $0, g_k(%rip)

.Lsw_kl:
    movl    g_k(%rip), %ecx
    cmpl    $4, %ecx
    jge     .Lsw_rl
    movl    g_idx(%rip), %eax
    movl    g_row(%rip), %edx
    movl    g_col(%rip), %r10d
    cmpl    $0, %ecx
    je      .Lsw_up
    cmpl    $1, %ecx
    je      .Lsw_down
    cmpl    $2, %ecx
    je      .Lsw_left
    leal    1(%r10), %r11d
    cmpl    %r13d, %r11d
    jge     .Lsw_knext
    leal    1(%rax), %r11d
    jmp     .Lsw_have
.Lsw_up:
    testl   %edx, %edx
    jz      .Lsw_knext
    movl    %eax, %r11d
    subl    %r13d, %r11d
    jmp     .Lsw_have
.Lsw_down:
    leal    1(%rdx), %r15d
    cmpl    %r12d, %r15d
    jge     .Lsw_knext
    movl    %eax, %r11d
    addl    %r13d, %r11d
    jmp     .Lsw_have
.Lsw_left:
    testl   %r10d, %r10d
    jz      .Lsw_knext
    leal    -1(%rax), %r11d

.Lsw_have:
    leaq    g_vis(%rip), %rdi
    movslq  %r11d, %rcx
    cmpb    $0, (%rdi,%rcx)
    jne     .Lsw_knext
    movl    %r11d, %eax
    xorl    %edx, %edx
    divl    %r13d
    movslq  %eax, %rax
    movq    (%rbx,%rax,8), %rsi
    movslq  %edx, %rdx
    movl    (%rsi,%rdx,4), %eax
    cmpl    g_t(%rip), %eax
    jg      .Lsw_knext
    movb    $1, (%rdi,%rcx)
    leaq    g_q(%rip), %rsi
    movl    g_tail(%rip), %ecx
    movslq  %ecx, %rcx
    movl    %r11d, (%rsi,%rcx,4)
    incl    g_tail(%rip)
.Lsw_knext:
    incl    g_k(%rip)
    jmp     .Lsw_kl
.Lsw_ok:
    movl    $1, %eax
    popq    %r15
    ret
.Lsw_fail:
    xorl    %eax, %eax
    popq    %r15
    ret

    .bss
    .align  4
g_vis:
    .zero   2500
g_q:
    .zero   10000
g_head:
    .zero   4
g_tail:
    .zero   4
g_k:
    .zero   4
g_t:
    .zero   4
g_idx:
    .zero   4
g_row:
    .zero   4
g_col:
    .zero   4
g_mid:
    .zero   4

    .section .note.GNU-stack,"",@progbits
