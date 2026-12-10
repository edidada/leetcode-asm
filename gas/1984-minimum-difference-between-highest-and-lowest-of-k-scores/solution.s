# LeetCode 1984. Minimum Difference Between Highest and Lowest of K Scores
# int minimumDifference(int *nums, int numsSize, int k)
# 排序后滑动长度为 k 的窗口，窗口首尾之差的最小值即答案。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  minimumDifference
    .type   minimumDifference, @function
minimumDifference:
    pushq   %rbx
    movl    %edx, %ebx              # k
    call    .Lsort_int
    movl    %ebx, %ecx
    decl    %ecx                    # i = k - 1
    movl    $0x7fffffff, %r8d
.Lmd_loop:
    cmpl    %esi, %ecx
    jge     .Lmd_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %r9d
    subl    %ebx, %r9d
    incl    %r9d                    # i - k + 1
    movl    (%rdi,%r9,4), %r10d
    subl    %r10d, %eax
    cmpl    %r8d, %eax
    jge     .Lmd_next
    movl    %eax, %r8d
.Lmd_next:
    incl    %ecx
    jmp     .Lmd_loop
.Lmd_done:
    movl    %r8d, %eax
    popq    %rbx
    ret
    .size   minimumDifference, .-minimumDifference

.Lsort_int:
    movl    $1, %ecx
.Lso_outer:
    cmpl    %esi, %ecx
    jge     .Lso_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lso_inner:
    cmpl    $0, %edx
    jl      .Lso_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lso_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lso_inner
.Lso_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lso_outer
.Lso_done:
    ret

    .section .note.GNU-stack,"",@progbits