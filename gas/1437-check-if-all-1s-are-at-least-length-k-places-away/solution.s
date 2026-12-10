# LeetCode 1437. Check If All 1's Are at Least Length K Places Away
# bool kLengthApart(int *nums, int numsSize, int k)
# 记录上一个 1 的下标，若相邻两个 1 之间的 0 的个数小于 k 则返回 false。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  kLengthApart
    .type   kLengthApart, @function
kLengthApart:
    movl    $-1, %r8d               # index of previous 1
    xorl    %ecx, %ecx              # i

.Lkl_loop:
    cmpl    %esi, %ecx
    jge     .Lkl_ok
    cmpl    $1, (%rdi,%rcx,4)
    jne     .Lkl_next
    cmpl    $-1, %r8d
    je      .Lkl_set_last
    movl    %ecx, %eax
    subl    %r8d, %eax
    decl    %eax                    # 两个 1 之间的 0 的个数
    cmpl    %edx, %eax
    jl      .Lkl_false
.Lkl_set_last:
    movl    %ecx, %r8d
.Lkl_next:
    incl    %ecx
    jmp     .Lkl_loop

.Lkl_ok:
    movl    $1, %eax
    ret
.Lkl_false:
    xorl    %eax, %eax
    ret
    .size   kLengthApart, .-kLengthApart

    .section .note.GNU-stack,"",@progbits