# LeetCode 2951. Find the Peaks
# int *findPeaks(int *mountain, int mountainSize, int *returnSize)
# 峰值为严格大于左右相邻元素的内部下标，遍历 1..n-2 记录到静态数组。
#
# System V AMD64 ABI: rdi = mountain, esi = mountainSize, rdx = returnSize

    .text
    .globl  findPeaks
    .type   findPeaks, @function
findPeaks:
    movq    %rdx, %r11              # returnSize
    leaq    peaks_result(%rip), %r8
    xorl    %r9d, %r9d              # count
    movl    $1, %eax                # index

.Lfp_loop:
    leal    -1(%rsi), %ecx          # n - 1
    cmpl    %ecx, %eax
    jge     .Lfp_done
    movl    (%rdi,%rax,4), %ecx
    movl    -4(%rdi,%rax,4), %edx
    cmpl    %edx, %ecx
    jle     .Lfp_next
    movl    4(%rdi,%rax,4), %edx
    cmpl    %edx, %ecx
    jle     .Lfp_next
    movl    %eax, (%r8,%r9,4)
    incl    %r9d
.Lfp_next:
    incl    %eax
    jmp     .Lfp_loop

.Lfp_done:
    movl    %r9d, (%r11)
    movq    %r8, %rax
    ret
    .size   findPeaks, .-findPeaks

    .bss
    .align  4
peaks_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits