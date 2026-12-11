# LeetCode 2244. Minimum Rounds to Complete All Tasks
# int minimumRounds(int *tasks, int tasksSize)
# 同一难度只能整批完成，所以先统计每种难度的任务数。数量为 1 时无解；
# 否则每轮 2 或 3 个，最少轮数为 ceil(count / 3) = (count + 2) / 3。
#
# System V AMD64 ABI: rdi = tasks, esi = tasksSize

    .text
    .globl  minimumRounds
    .type   minimumRounds, @function
minimumRounds:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    leaq    mr_copy(%rip), %rbx
    movl    %esi, %r12d
    xorl    %ecx, %ecx
.Lmr_copy:
    cmpl    %r12d, %ecx
    jge     .Lmr_copied
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmr_copy

.Lmr_copied:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lhsort

    xorl    %r15d, %r15d            # 答案
    xorl    %r13d, %r13d            # i
.Lmr_outer:
    cmpl    %r12d, %r13d
    jge     .Lmr_done
    movl    %r13d, %r14d
    incl    %r14d                   # j
.Lmr_run:
    cmpl    %r12d, %r14d
    jge     .Lmr_run_done
    movl    (%rbx,%r13,4), %ecx
    cmpl    %ecx, (%rbx,%r14,4)
    jne     .Lmr_run_done
    incl    %r14d
    jmp     .Lmr_run
.Lmr_run_done:
    movl    %r14d, %ecx
    subl    %r13d, %ecx             # 这一组数量
    cmpl    $1, %ecx
    je      .Lmr_impossible
    leal    2(%rcx), %eax
    xorl    %edx, %edx
    movl    $3, %r8d
    divl    %r8d
    addl    %eax, %r15d
    movl    %r14d, %r13d
    jmp     .Lmr_outer

.Lmr_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lmr_impossible:
    movl    $-1, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minimumRounds, .-minimumRounds

# void hsort(int *a, int n)：原地堆排序（升序）
.Lhsort:
    cmpl    $2, %esi
    jl      .Lh_ret

    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lh_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift
    decl    %r13d
    jns     .Lh_build

    movl    %r12d, %r13d
    decl    %r13d
.Lh_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift
    decl    %r13d
    jnz     .Lh_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lh_ret:
    ret

# void sift(int *a, int start, int end)：大顶堆下沉，end 为开区间
.Lsift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Ls_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Ls_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Ls_no_right
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r10d, (%rdi,%r9,4)
    jle     .Ls_no_right
    movl    %r9d, %ecx
.Ls_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Ls_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Ls_loop
.Ls_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
mr_copy:
    .zero   400000

    .section .note.GNU-stack,"",@progbits