# LeetCode 852. Peak Index in a Mountain Array
# int peakIndexInMountainArray(int *arr, int arrSize)
# 二分：只要 arr[mid] < arr[mid+1] 就说明峰在右侧。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  peakIndexInMountainArray
    .type   peakIndexInMountainArray, @function
peakIndexInMountainArray:
    xorl    %ecx, %ecx              # lo
    movl    %esi, %edx
    decl    %edx                    # hi
.Lpi_loop:
    cmpl    %edx, %ecx
    jge     .Lpi_done
    movl    %ecx, %eax
    addl    %edx, %eax
    shrl    $1, %eax                # mid
    movslq  %eax, %r8
    movl    (%rdi,%r8,4), %r9d
    cmpl    4(%rdi,%r8,4), %r9d
    jge     .Lpi_left
    leal    1(%rax), %ecx
    jmp     .Lpi_loop
.Lpi_left:
    movl    %eax, %edx
    jmp     .Lpi_loop
.Lpi_done:
    movl    %ecx, %eax
    ret
    .size   peakIndexInMountainArray, .-peakIndexInMountainArray

    .section .note.GNU-stack,"",@progbits