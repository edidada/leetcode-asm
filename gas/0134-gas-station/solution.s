# LeetCode 134. Gas Station
# int canCompleteCircuit(int *gas, int gasSize, int *cost, int costSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 一次扫描：累计总差值判断是否有解；当前油量为负时把起点后移并清零。

    .text
    .globl  canCompleteCircuit
    .type   canCompleteCircuit, @function
canCompleteCircuit:
    xorl    %r8d, %r8d
    xorl    %r9d, %r9d
    xorl    %r10d, %r10d
    xorl    %r11d, %r11d
.Lcc_l:
    cmpl    %esi, %r11d
    jge     .Lcc_d
    movl    (%rdi,%r11,4), %eax
    subl    (%rdx,%r11,4), %eax
    addl    %eax, %r8d
    addl    %eax, %r9d
    testl   %r9d, %r9d
    jns     .Lcc_nx
    xorl    %r9d, %r9d
    leal    1(%r11d), %r10d
.Lcc_nx:
    incl    %r11d
    jmp     .Lcc_l
.Lcc_d:
    testl   %r8d, %r8d
    js      .Lcc_neg
    movl    %r10d, %eax
    ret
.Lcc_neg:
    movl    $-1, %eax
    ret
    .size   canCompleteCircuit, .-canCompleteCircuit

    .section .note.GNU-stack,"",@progbits