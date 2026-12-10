# LeetCode 941. Valid Mountain Array
# bool validMountainArray(int *arr, int arrSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = arr, esi = arrSize, 返回值 al
# 先严格上升、再严格下降，且起点和终点都不能是峰

    .text
    .globl  validMountainArray
    .type   validMountainArray, @function
validMountainArray:
    cmpl    $3, %esi
    jl      .Lvma_false
    xorl    %ecx, %ecx
.Lvma_climb:
    leal    1(%rcx), %edx
    cmpl    %esi, %edx
    jge     .Lvma_false
    movl    (%rdi,%rcx,4), %eax
    cmpl    (%rdi,%rdx,4), %eax
    jge     .Lvma_peak
    incl    %ecx
    jmp     .Lvma_climb
.Lvma_peak:
    testl   %ecx, %ecx
    jz      .Lvma_false             # 峰在起点
    leal    -1(%rsi), %edx
    cmpl    %edx, %ecx
    je      .Lvma_false             # 峰在终点
.Lvma_descent:
    leal    1(%rcx), %edx
    cmpl    %esi, %edx
    jge     .Lvma_check_end
    movl    (%rdi,%rcx,4), %eax
    cmpl    (%rdi,%rdx,4), %eax
    jle     .Lvma_false             # 下降段出现非严格下降
    incl    %ecx
    jmp     .Lvma_descent
.Lvma_check_end:
    leal    -1(%rsi), %edx
    cmpl    %edx, %ecx
    sete    %al
    movzbl  %al, %eax
    ret
.Lvma_false:
    xorl    %eax, %eax
    ret
    .size   validMountainArray, .-validMountainArray

    .section .note.GNU-stack,"",@progbits