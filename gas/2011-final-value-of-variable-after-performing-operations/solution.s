# LeetCode 2011. Final Value of Variable After Performing Operations
# int finalValueAfterOperations(char **operations, int operationsSize)
# 每个操作形如 ++X / X++ / --X / X--，看第 2 个字符即可判断加减。
#
# System V AMD64 ABI: rdi = operations, esi = operationsSize, 返回值 eax

    .text
    .globl  finalValueAfterOperations
    .type   finalValueAfterOperations, @function
finalValueAfterOperations:
    xorl    %eax, %eax              # x
    xorl    %ecx, %ecx

.Lfv_loop:
    cmpl    %esi, %ecx
    jge     .Lfv_done
    movq    (%rdi,%rcx,8), %rdx
    cmpb    $43, 1(%rdx)            # '+'
    je      .Lfv_increment
    decl    %eax
    jmp     .Lfv_next
.Lfv_increment:
    incl    %eax
.Lfv_next:
    incl    %ecx
    jmp     .Lfv_loop

.Lfv_done:
    ret
    .size   finalValueAfterOperations, .-finalValueAfterOperations

    .section .note.GNU-stack,"",@progbits