# LeetCode 2860. Happy Students
# int countWays(int *nums, int numsSize)
# 排序后枚举选中的学生人数 k。若选中前 k 个，则需要
# nums[k-1] < k（被选中的都开心）且 nums[k] > k（未选中的都开心）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  countWays
    .type   countWays, @function
countWays:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n

    cmpl    $2, %r12d
    jl      .Lcw_check

    # 堆排序
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lcw_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lmsift
    decl    %r13d
    jns     .Lcw_build

    movl    %r12d, %r13d
    decl    %r13d
.Lcw_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lmsift
    decl    %r13d
    jnz     .Lcw_extract

.Lcw_check:
    xorl    %r13d, %r13d            # k = 选中的学生人数
    xorl    %r14d, %r14d            # 答案
.Lcw_loop:
    cmpl    %r12d, %r13d
    jg      .Lcw_done

    testl   %r13d, %r13d
    jz      .Lcw_left_ok
    movl    -4(%rbx,%r13,4), %eax
    cmpl    %r13d, %eax
    jge     .Lcw_next               # 最大被选中者不满足 < k
.Lcw_left_ok:
    cmpl    %r12d, %r13d
    jge     .Lcw_count
    movl    (%rbx,%r13,4), %eax
    cmpl    %r13d, %eax
    jle     .Lcw_next               # 最小未选中者不满足 > k
.Lcw_count:
    incl    %r14d
.Lcw_next:
    incl    %r13d
    jmp     .Lcw_loop

.Lcw_done:
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countWays, .-countWays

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