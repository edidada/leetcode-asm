# LeetCode 2139. Minimum Moves to Reach Target Score
# int minMovesTarget(int target, int maxDoubles)
# 从 target 倒推：还有翻倍次数时偶数优先减半、奇数先减一；
# 翻倍次数用完后只能一路减到 1。
#
# System V AMD64 ABI: edi = target, esi = maxDoubles

    .text
    .globl  minMovesTarget
    .type   minMovesTarget, @function
minMovesTarget:
    xorl    %eax, %eax              # moves

.Lmt_loop:
    cmpl    $1, %edi
    jle     .Lmt_done
    testl   %esi, %esi
    jz      .Lmt_no_double
    testl   $1, %edi
    jz      .Lmt_halve
    decl    %edi
    incl    %eax
    jmp     .Lmt_loop

.Lmt_halve:
    shrl    $1, %edi
    decl    %esi
    incl    %eax
    jmp     .Lmt_loop

.Lmt_no_double:
    leal    -1(%rax,%rdi), %eax
.Lmt_done:
    ret
    .size   minMovesTarget, .-minMovesTarget

    .section .note.GNU-stack,"",@progbits