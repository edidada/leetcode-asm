# LeetCode 2779. Maximum Beauty of an Array After Applying Operation
# int maximumBeauty(int *nums, int numsSize, int k)
# 每个元素可以变成 [x-k, x+k] 内任意整数，因此选出的一组成员在排序后
# 满足最大值 - 最小值 <= 2k 即可。排序后滑动窗口求最长区间。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  maximumBeauty
    .type   maximumBeauty, @function
maximumBeauty:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n
    movl    %edx, %r13d
    addl    %r13d, %r13d            # 2k

    cmpl    $2, %r12d
    jl      .Lmb_window

    # 堆排序
    movl    %r12d, %r14d
    shrl    $1, %r14d
    decl    %r14d
.Lmb_build:
    movq    %rbx, %rdi
    movl    %r14d, %esi
    movl    %r12d, %edx
    call    .Lmsift
    decl    %r14d
    jns     .Lmb_build

    movl    %r12d, %r14d
    decl    %r14d
.Lmb_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r14,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r14,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r14d, %edx
    call    .Lmsift
    decl    %r14d
    jnz     .Lmb_extract

.Lmb_window:
    xorl    %r8d, %r8d              # left
    xorl    %r9d, %r9d              # right
    xorl    %r10d, %r10d            # best
.Lmb_loop:
    cmpl    %r12d, %r9d
    jge     .Lmb_done
    movl    (%rbx,%r9,4), %eax
    subl    (%rbx,%r8,4), %eax
    cmpl    %r13d, %eax
    jle     .Lmb_count
    incl    %r8d
    jmp     .Lmb_loop
.Lmb_count:
    movl    %r9d, %eax
    subl    %r8d, %eax
    incl    %eax
    cmpl    %r10d, %eax
    jle     .Lmb_next
    movl    %eax, %r10d
.Lmb_next:
    incl    %r9d
    jmp     .Lmb_loop

.Lmb_done:
    movl    %r10d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumBeauty, .-maximumBeauty

# void msift(int *a, int root, int end)，end 为开区间。
.Lmsift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lms_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lms_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lms_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lms_no_right
    movl    %r9d, %ecx
.Lms_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lms_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lms_loop
.Lms_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .section .note.GNU-stack,"",@progbits