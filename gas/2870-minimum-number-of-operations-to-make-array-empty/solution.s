# LeetCode 2870. Minimum Number of Operations to Make Array Empty
# int minOperationsEmpty(int *nums, int numsSize)
# 相同数字必须一起删除，删除次数只取决于出现次数 c：
# c == 1 时无解；否则每次删 2 个或 3 个，最少次数为 ceil(c / 3)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minOperationsEmpty
    .type   minOperationsEmpty, @function
minOperationsEmpty:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # nums
    movl    %esi, %r12d             # n

    cmpl    $2, %r12d
    jl      .Lme_run_init

    # 堆排序，把相同数字聚到一起
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lme_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lmsift
    decl    %r13d
    jns     .Lme_build

    movl    %r12d, %r13d
    decl    %r13d
.Lme_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lmsift
    decl    %r13d
    jnz     .Lme_extract

.Lme_run_init:
    xorl    %r13d, %r13d            # 下标
    xorl    %r14d, %r14d            # 操作数

.Lme_run:
    cmpl    %r12d, %r13d
    jge     .Lme_done
    movl    (%rbx,%r13,4), %eax
    movl    $1, %r15d               # 当前数字出现次数
.Lme_count_run:
    incl    %r13d
    cmpl    %r12d, %r13d
    jge     .Lme_run_done
    cmpl    %eax, (%rbx,%r13,4)
    jne     .Lme_run_done
    incl    %r15d
    jmp     .Lme_count_run

.Lme_run_done:
    cmpl    $1, %r15d
    je      .Lme_fail
    movl    %r15d, %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx                    # eax = c / 3, edx = c % 3
    addl    %eax, %r14d
    testl   %edx, %edx
    jz      .Lme_run
    incl    %r14d                   # 余数用一次 2 个操作处理
    jmp     .Lme_run

.Lme_done:
    movl    %r14d, %eax
    jmp     .Lme_epilogue
.Lme_fail:
    movl    $-1, %eax
.Lme_epilogue:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minOperationsEmpty, .-minOperationsEmpty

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