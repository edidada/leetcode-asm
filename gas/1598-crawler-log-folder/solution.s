# LeetCode 1598. Crawler Log Folder
# int minOperations(char **logs, int logsSize)
# 维护当前目录深度：普通文件夹加一，"../" 减一（不小于 0），"./" 不变。
#
# System V AMD64 ABI: rdi = logs, esi = logsSize

    .text
    .globl  minOperations
    .type   minOperations, @function
minOperations:
    xorl    %eax, %eax              # depth = 0
    xorl    %ecx, %ecx              # i = 0

.Lmo_loop:
    cmpl    %esi, %ecx
    jge     .Lmo_done
    movq    (%rdi,%rcx,8), %r8
    cmpb    $46, (%r8)              # '.'
    jne     .Lmo_up
    cmpb    $46, 1(%r8)
    jne     .Lmo_next               # "./" -> no change
    testl   %eax, %eax
    jz      .Lmo_next               # already at root
    decl    %eax
    jmp     .Lmo_next

.Lmo_up:
    incl    %eax

.Lmo_next:
    incl    %ecx
    jmp     .Lmo_loop

.Lmo_done:
    ret
    .size   minOperations, .-minOperations

    .section .note.GNU-stack,"",@progbits