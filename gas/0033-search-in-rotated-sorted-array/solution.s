# LeetCode 33. Search in Rotated Sorted Array
# int search(int *nums, int numsSize, int target)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n, edx = target
# 二分 + 判断哪一半有序

    .text
    .globl  search
    .type   search, @function
search:
    xorl    %r8d, %r8d              # lo = 0
    movl    %esi, %r9d
    decl    %r9d                    # hi = n - 1
.Lbs_loop:
    cmpl    %r9d, %r8d
    jg      .Lbs_no
    movl    %r8d, %eax
    addl    %r9d, %eax
    shrl    $1, %eax                # mid
    movl    (%rdi,%rax,4), %ecx     # nums[mid]
    cmpl    %edx, %ecx
    je      .Lbs_yes
    movl    (%rdi,%r8,4), %r10d     # nums[lo]
    cmpl    %ecx, %r10d
    jg      .Lbs_right_sorted
    cmpl    %r10d, %edx
    jl      .Lbs_go_right           # target < nums[lo]
    cmpl    %ecx, %edx
    jge     .Lbs_go_right           # target >= nums[mid]
    movl    %eax, %r9d
    decl    %r9d
    jmp     .Lbs_loop
.Lbs_right_sorted:
    cmpl    %ecx, %edx
    jle     .Lbs_go_left            # target <= nums[mid]
    movl    (%rdi,%r9,4), %r10d     # nums[hi]
    cmpl    %r10d, %edx
    jg      .Lbs_go_left            # target > nums[hi]
.Lbs_go_right:
    movl    %eax, %r8d
    incl    %r8d
    jmp     .Lbs_loop
.Lbs_go_left:
    movl    %eax, %r9d
    decl    %r9d
    jmp     .Lbs_loop
.Lbs_yes:
    ret
.Lbs_no:
    movl    $-1, %eax
    ret
    .size   search, .-search

    .section .note.GNU-stack,"",@progbits