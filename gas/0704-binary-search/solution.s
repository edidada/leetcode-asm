# LeetCode 704. Binary Search
# int search(int *nums, int numsSize, int target)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  search
    .type   search, @function
search:
    movl    %edx, %r9d            # save target (edx is reused for mid below)
    xorl    %eax, %eax            # lo = 0
    movl    %esi, %ecx            # hi = numsSize
.Lloop:
    cmpl    %ecx, %eax
    jge     .Lnot_found
    movl    %ecx, %edx
    subl    %eax, %edx
    shrl    $1, %edx
    addl    %eax, %edx            # mid = lo + (hi - lo) / 2
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %r9d, %r8d            # nums[mid] - target
    je      .Lfound
    jl      .Lgo_right            # nums[mid] < target
    movl    %edx, %ecx            # nums[mid] > target: hi = mid
    jmp     .Lloop
.Lgo_right:
    leal    1(%rdx), %eax         # lo = mid + 1
    jmp     .Lloop
.Lfound:
    movl    %edx, %eax
    ret
.Lnot_found:
    movl    $-1, %eax
    ret
    .size   search, .-search

    .section .note.GNU-stack,"",@progbits
