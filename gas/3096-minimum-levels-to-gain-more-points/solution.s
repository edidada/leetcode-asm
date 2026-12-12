# LeetCode 3096. Minimum Levels to Gain More Points
# int minimumLevels(int *possible, int possibleSize)
# 先算总分（1 分 / -1 分），再从前往后累加，只要当前分数严格大于剩余分数
# 且还没到最后一关，就返回已通过的关卡数。
#
# System V AMD64 ABI: rdi = possible, esi = possibleSize, 返回值 eax

    .text
    .globl  minimumLevels
    .type   minimumLevels, @function
minimumLevels:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lml_total:
    cmpl    %esi, %ecx
    jge     .Lml_total_done
    movslq  %ecx, %rdx
    movl    (%rdi,%rdx,4), %edx
    testl   %edx, %edx
    jz      .Lml_neg
    incl    %eax
    jmp     .Lml_next
.Lml_neg:
    decl    %eax
.Lml_next:
    incl    %ecx
    jmp     .Lml_total
.Lml_total_done:
    movl    %eax, %r8d
    xorl    %r9d, %r9d
    xorl    %ecx, %ecx
.Lml_loop:
    movl    %esi, %edx
    decl    %edx
    cmpl    %edx, %ecx
    jge     .Lml_none
    movslq  %ecx, %rdx
    movl    (%rdi,%rdx,4), %edx
    testl   %edx, %edx
    jz      .Lml_l_neg
    incl    %r9d
    jmp     .Lml_chk
.Lml_l_neg:
    decl    %r9d
.Lml_chk:
    movl    %r8d, %edx
    subl    %r9d, %edx
    cmpl    %edx, %r9d
    jle     .Lml_nx
    movl    %ecx, %eax
    incl    %eax
    ret
.Lml_nx:
    incl    %ecx
    jmp     .Lml_loop
.Lml_none:
    movl    $-1, %eax
    ret
    .size   minimumLevels, .-minimumLevels

    .section .note.GNU-stack,"",@progbits