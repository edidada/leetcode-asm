# LeetCode 822. Card Flipping Game
# int flipgame(int *fronts, int *backs, int frontsSize)
#
# 正反相同的数字永远不可能成为答案；其余数字中取最小。
#
# System V AMD64 ABI: rdi = fronts, rsi = backs, edx = frontsSize, 返回值 eax

    .text
    .globl  flipgame
    .type   flipgame, @function
flipgame:
    pushq   %rbx
    leaq    bad(%rip), %rbx
    xorl    %eax, %eax
    movl    $2001, %ecx
.Lfg_clr:
    movl    $0, (%rbx,%rax,4)
    incl    %eax
    cmpl    %ecx, %eax
    jb      .Lfg_clr

    xorl    %ecx, %ecx
.Lfg_mark:
    cmpl    %edx, %ecx
    jge     .Lfg_scan
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %r8d
    movl    (%rsi,%rax,4), %r9d
    cmpl    %r9d, %r8d
    jne     .Lfg_mnext
    movslq  %r8d, %r8
    movl    $1, (%rbx,%r8,4)
.Lfg_mnext:
    incl    %ecx
    jmp     .Lfg_mark

.Lfg_scan:
    movl    $0x7fffffff, %r10d
    xorl    %ecx, %ecx
.Lfg_sl:
    cmpl    %edx, %ecx
    jge     .Lfg_done
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %r8d
    movslq  %r8d, %r8
    cmpl    $0, (%rbx,%r8,4)
    jne     .Lfg_b1
    cmpl    %r10d, %r8d
    jge     .Lfg_b1
    movl    %r8d, %r10d
.Lfg_b1:
    movl    (%rsi,%rax,4), %r8d
    movslq  %r8d, %r8
    cmpl    $0, (%rbx,%r8,4)
    jne     .Lfg_b2
    cmpl    %r10d, %r8d
    jge     .Lfg_b2
    movl    %r8d, %r10d
.Lfg_b2:
    incl    %ecx
    jmp     .Lfg_sl
.Lfg_done:
    cmpl    $0x7fffffff, %r10d
    jne     .Lfg_out
    xorl    %r10d, %r10d
.Lfg_out:
    movl    %r10d, %eax
    popq    %rbx
    ret
    .size   flipgame, .-flipgame

    .bss
    .align  4
bad:
    .zero   8004

    .section .note.GNU-stack,"",@progbits
