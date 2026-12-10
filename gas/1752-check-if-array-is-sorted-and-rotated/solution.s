# LeetCode 1752. Check if Array Is Sorted and Rotated
# bool check(int *nums, int numsSize)
# 统计满足 nums[i] 大于 nums[(i+1) % n] 的位置个数，不超过 1 即为有序且轮转。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax (0/1)

    .text
    .globl  check
    .type   check, @function
check:
    xorl    %eax, %eax              # descent count
    xorl    %ecx, %ecx              # i = 0
    cmpl    $1, %esi
    jle     .Lck_done

.Lck_loop:
    cmpl    %esi, %ecx
    jge     .Lck_done
    movl    (%rdi,%rcx,4), %r8d
    leal    1(%rcx), %r9d
    cmpl    %esi, %r9d
    jl      .Lck_have_next
    xorl    %r9d, %r9d              # wrap to index 0
.Lck_have_next:
    movl    (%rdi,%r9,4), %r10d
    cmpl    %r10d, %r8d
    jle     .Lck_next
    incl    %eax
.Lck_next:
    incl    %ecx
    jmp     .Lck_loop

.Lck_done:
    cmpl    $1, %eax
    setle   %al
    movzbl  %al, %eax
    ret
    .size   check, .-check

    .section .note.GNU-stack,"",@progbits