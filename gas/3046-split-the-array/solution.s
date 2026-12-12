# LeetCode 3046. Split the Array
# bool isPossibleToSplit(int *nums, int numsSize)
# 要把数组分成两个互不相同的集合，任一数值在原数组中最多只能出现两次。
# 统计频次，一旦某值出现超过 2 次就返回 false。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax = 0/1

    .text
    .globl  isPossibleToSplit
    .type   isPossibleToSplit, @function
isPossibleToSplit:
    leaq    split_counts(%rip), %r8

    xorl    %eax, %eax
.Lips_zero:
    cmpl    $101, %eax
    jge     .Lips_count
    movl    $0, (%r8,%rax,4)
    incl    %eax
    jmp     .Lips_zero

.Lips_count:
    xorl    %ecx, %ecx
.Lips_loop:
    cmpl    %esi, %ecx
    jge     .Lips_ok
    movl    (%rdi,%rcx,4), %edx
    incl    (%r8,%rdx,4)
    cmpl    $2, (%r8,%rdx,4)
    jg      .Lips_no
    incl    %ecx
    jmp     .Lips_loop

.Lips_ok:
    movl    $1, %eax
    ret
.Lips_no:
    xorl    %eax, %eax
    ret
    .size   isPossibleToSplit, .-isPossibleToSplit

    .bss
    .align  4
split_counts:
    .zero   404

    .section .note.GNU-stack,"",@progbits