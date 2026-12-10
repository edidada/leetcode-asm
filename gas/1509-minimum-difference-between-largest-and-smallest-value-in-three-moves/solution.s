# LeetCode 1509. Minimum Difference Between Largest and Smallest Value in
#              Three Moves
# int minDifference(int *nums, int numsSize)
# 三次操作等价于从两端共删除 3 个元素。排序后，答案只可能是以下四种：
#   nums[n-4] - nums[0]
#   nums[n-3] - nums[1]
#   nums[n-2] - nums[2]
#   nums[n-1] - nums[3]
# 这里不整体排序，只线性维护最小的 4 个和最大的 4 个元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minDifference
    .type   minDifference, @function
minDifference:
    pushq   %rbx
    cmpl    $4, %esi
    jle     .Lmd_zero
    subq    $40, %rsp               # rsp: 最小 4 个, rsp+16: 最大 4 个

    movl    $0x7fffffff, %eax
    movl    %eax, (%rsp)
    movl    %eax, 4(%rsp)
    movl    %eax, 8(%rsp)
    movl    %eax, 12(%rsp)
    movl    $0x80000000, %eax
    movl    %eax, 16(%rsp)
    movl    %eax, 20(%rsp)
    movl    %eax, 24(%rsp)
    movl    %eax, 28(%rsp)

    xorl    %r8d, %r8d
.Lmd_outer:
    cmpl    %esi, %r8d
    jge     .Lmd_compute
    movl    (%rdi,%r8,4), %edx

    # ---- 维护最小的 4 个元素（升序）----
    movl    12(%rsp), %eax
    cmpl    %eax, %edx
    jge     .Lmd_s_done

    movl    $2, %ecx
.Lmd_s_find:
    cmpl    $0, %ecx
    jl      .Lmd_s_insert0
    cmpl    %edx, (%rsp,%rcx,4)
    jle     .Lmd_s_found
    decl    %ecx
    jmp     .Lmd_s_find

.Lmd_s_insert0:
    movl    8(%rsp), %eax
    movl    %eax, 12(%rsp)
    movl    4(%rsp), %eax
    movl    %eax, 8(%rsp)
    movl    (%rsp), %eax
    movl    %eax, 4(%rsp)
    movl    %edx, (%rsp)
    jmp     .Lmd_s_done

.Lmd_s_found:
    movl    $3, %eax
.Lmd_s_shift:
    cmpl    %ecx, %eax
    jle     .Lmd_s_place
    movl    -4(%rsp,%rax,4), %r9d
    movl    %r9d, (%rsp,%rax,4)
    decl    %eax
    jmp     .Lmd_s_shift
.Lmd_s_place:
    leal    1(%rcx), %eax
    movl    %edx, (%rsp,%rax,4)
.Lmd_s_done:

    # ---- 维护最大的 4 个元素（升序）----
    movl    16(%rsp), %eax
    cmpl    %eax, %edx
    jle     .Lmd_l_done

    movl    $1, %ecx
.Lmd_l_find:
    cmpl    $3, %ecx
    jg      .Lmd_l_append
    cmpl    %edx, 16(%rsp,%rcx,4)
    jg      .Lmd_l_found
    incl    %ecx
    jmp     .Lmd_l_find

.Lmd_l_append:
    movl    20(%rsp), %eax
    movl    %eax, 16(%rsp)
    movl    24(%rsp), %eax
    movl    %eax, 20(%rsp)
    movl    28(%rsp), %eax
    movl    %eax, 24(%rsp)
    movl    %edx, 28(%rsp)
    jmp     .Lmd_l_done

.Lmd_l_found:
    xorl    %eax, %eax
.Lmd_l_shift:
    cmpl    %ecx, %eax
    jge     .Lmd_l_place
    movl    20(%rsp,%rax,4), %r9d
    movl    %r9d, 16(%rsp,%rax,4)
    incl    %eax
    jmp     .Lmd_l_shift
.Lmd_l_place:
    leal    -1(%rcx), %eax
    movl    %edx, 16(%rsp,%rax,4)
.Lmd_l_done:

    incl    %r8d
    jmp     .Lmd_outer

.Lmd_compute:
    movl    $0x7fffffff, %ebx
    xorl    %ecx, %ecx
.Lmd_cmp_loop:
    cmpl    $4, %ecx
    jge     .Lmd_done
    movl    16(%rsp,%rcx,4), %eax
    subl    (%rsp,%rcx,4), %eax
    cmpl    %ebx, %eax
    jge     .Lmd_cmp_next
    movl    %eax, %ebx
.Lmd_cmp_next:
    incl    %ecx
    jmp     .Lmd_cmp_loop

.Lmd_done:
    movl    %ebx, %eax
    addq    $40, %rsp
    popq    %rbx
    ret

.Lmd_zero:
    xorl    %eax, %eax
    popq    %rbx
    ret
    .size   minDifference, .-minDifference

    .section .note.GNU-stack,"",@progbits