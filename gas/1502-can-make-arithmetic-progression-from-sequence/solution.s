# LeetCode 1502. Can Make Arithmetic Progression From Sequence
# bool canMakeArithmeticProgression(int *arr, int arrSize)
# 复制数组并排序，然后检查相邻差值是否全部相等。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 al

    .text
    .globl  canMakeArithmeticProgression
    .type   canMakeArithmeticProgression, @function
canMakeArithmeticProgression:
    leaq    ap_buffer(%rip), %r8

    # 复制数组
    xorl    %ecx, %ecx
.Lap_copy:
    cmpl    %esi, %ecx
    jge     .Lap_sort_start
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lap_copy

    # 插入排序
.Lap_sort_start:
    movl    $1, %ecx
.Lap_outer:
    cmpl    %esi, %ecx
    jge     .Lap_check
    movl    (%r8,%rcx,4), %eax
    movq    %rcx, %rdx
    decq    %rdx
.Lap_inner:
    cmpq    $0, %rdx
    jl      .Lap_place
    movl    (%r8,%rdx,4), %r9d
    cmpl    %eax, %r9d
    jle     .Lap_place
    movl    %r9d, 4(%r8,%rdx,4)
    decq    %rdx
    jmp     .Lap_inner
.Lap_place:
    movl    %eax, 4(%r8,%rdx,4)
    incl    %ecx
    jmp     .Lap_outer

.Lap_check:
    cmpl    $2, %esi
    jl      .Lap_true
    movl    4(%r8), %eax
    subl    (%r8), %eax             # 公差
    movl    $2, %ecx
.Lap_chk:
    cmpl    %esi, %ecx
    jge     .Lap_true
    movl    (%r8,%rcx,4), %edx
    subl    -4(%r8,%rcx,4), %edx
    cmpl    %eax, %edx
    jne     .Lap_false
    incl    %ecx
    jmp     .Lap_chk

.Lap_true:
    movl    $1, %eax
    ret
.Lap_false:
    xorl    %eax, %eax
    ret
    .size   canMakeArithmeticProgression, .-canMakeArithmeticProgression

    .bss
    .align  4
ap_buffer:
    .zero   4000

    .section .note.GNU-stack,"",@progbits