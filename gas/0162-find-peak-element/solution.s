# LeetCode 162. Find Peak Element
# int findPeakElement(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n
# 二分逼近峰点：上坡向右、下坡向左

    .text
    .globl  findPeakElement
    .type   findPeakElement, @function
findPeakElement:
    xorl    %r8d, %r8d              # lo
    movl    %esi, %r9d
    decl    %r9d                    # hi
.Lfp_loop:
    cmpl    %r9d, %r8d
    jge     .Lfp_done
    movl    %r8d, %eax
    addl    %r9d, %eax
    shrl    $1, %eax                # mid
    movl    %eax, %edx
    incl    %edx
    movl    (%rdi,%rax,4), %ecx
    cmpl    (%rdi,%rdx,4), %ecx
    jge     .Lfp_left                # nums[mid] >= nums[mid+1] → 峰在左侧
    movl    %eax, %r8d
    incl    %r8d
    jmp     .Lfp_loop
.Lfp_left:
    movl    %eax, %r9d
    jmp     .Lfp_loop
.Lfp_done:
    movl    %r8d, %eax
    ret
    .size   findPeakElement, .-findPeakElement

    .section .note.GNU-stack,"",@progbits