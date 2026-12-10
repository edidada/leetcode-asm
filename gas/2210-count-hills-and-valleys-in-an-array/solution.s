# LeetCode 2210. Count Hills and Valleys in an Array
# int countHillValley(int *nums, int numsSize)
# 先压缩掉相邻的重复元素，再统计严格大于/小于左右邻居的位置个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  countHillValley
    .type   countHillValley, @function
countHillValley:
    leaq    hv_buf(%rip), %r8
    xorl    %ecx, %ecx              # i
    xorl    %edx, %edx              # m
.Lhv_compress:
    cmpl    %esi, %ecx
    jge     .Lhv_compressed
    movl    (%rdi,%rcx,4), %eax
    testl   %edx, %edx
    jz      .Lhv_take
    cmpl    -4(%r8,%rdx,4), %eax
    je      .Lhv_skip
.Lhv_take:
    movl    %eax, (%r8,%rdx,4)
    incl    %edx
.Lhv_skip:
    incl    %ecx
    jmp     .Lhv_compress

.Lhv_compressed:
    xorl    %eax, %eax              # 答案
    movl    $1, %ecx
.Lhv_loop:
    movl    %edx, %r9d
    decl    %r9d
    cmpl    %r9d, %ecx
    jge     .Lhv_done
    movl    -4(%r8,%rcx,4), %r10d
    movl    (%r8,%rcx,4), %r11d
    movl    4(%r8,%rcx,4), %r9d

    cmpl    %r10d, %r11d
    jle     .Lhv_try_valley
    cmpl    %r9d, %r11d
    jle     .Lhv_next
    incl    %eax                    # 山峰
    jmp     .Lhv_next
.Lhv_try_valley:
    cmpl    %r10d, %r11d
    jge     .Lhv_next
    cmpl    %r9d, %r11d
    jge     .Lhv_next
    incl    %eax                    # 山谷
.Lhv_next:
    incl    %ecx
    jmp     .Lhv_loop
.Lhv_done:
    ret
    .size   countHillValley, .-countHillValley

    .bss
    .align  4
hv_buf:
    .zero   40000

    .section .note.GNU-stack,"",@progbits