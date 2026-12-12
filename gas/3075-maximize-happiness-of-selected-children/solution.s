# LeetCode 3075. Maximize Happiness of Selected Children
# long long maximumHappinessSum(int *happiness, int happinessSize, int k)
# 升序排序后从最大值开始取，第 i 个取到的值要减去 i（之前的孩子已使其减一），
# 负数则忽略。
#
# System V AMD64 ABI: rdi = happiness, esi = happinessSize, edx = k, 返回值 rax

    .text
    .globl  maximumHappinessSum
    .type   maximumHappinessSum, @function
maximumHappinessSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movl    %esi, %r12d
    movl    %edx, %r13d
    leaq    h9(%rip), %rbx
    xorl    %ecx, %ecx
.Lmhs_cp:
    cmpl    %r12d, %ecx
    jge     .Lmhs_cpd
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lmhs_cp
.Lmhs_cpd:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_i32
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lmhs_l:
    cmpl    %r13d, %ecx
    jge     .Lmhs_ld
    movl    %r12d, %edx
    decl    %edx
    subl    %ecx, %edx
    movslq  %edx, %rdx
    movslq  (%rbx,%rdx,4), %r8
    subq    %rcx, %r8
    jle     .Lmhs_nx
    addq    %r8, %rax
.Lmhs_nx:
    incl    %ecx
    jmp     .Lmhs_l
.Lmhs_ld:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumHappinessSum, .-maximumHappinessSum

# ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
.Lsort_i32:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %r12d, %r13d
    sarl    $1, %r13d
.Lsi_build:
    decl    %r13d
    js      .Lsi_bd
    movl    %r13d, %r14d
    movl    %r12d, %r15d
    call    .Lsift
    jmp     .Lsi_build
.Lsi_bd:
    movl    %r12d, %r13d
    decl    %r13d
.Lsi_sort:
    cmpl    $0, %r13d
    jle     .Lsi_done
    movslq  %r13d, %rax
    movl    (%rbx), %ecx
    movl    (%rbx,%rax,4), %edx
    movl    %edx, (%rbx)
    movl    %ecx, (%rbx,%rax,4)
    movl    $0, %r14d
    movl    %r13d, %r15d
    call    .Lsift
    decl    %r13d
    jmp     .Lsi_sort
.Lsi_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lsift:
    movl    %r14d, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %r15d, %eax
    jge     .Lsret
    movl    %eax, %r8d
    leal    1(%rax), %ecx
    cmpl    %r15d, %ecx
    jge     .Ls_noc
    movslq  %eax, %rdx
    movl    (%rbx,%rdx,4), %r9d
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %r10d
    cmpl    %r9d, %r10d
    jle     .Ls_noc
    movl    %ecx, %r8d
.Ls_noc:
    movslq  %r14d, %rdx
    movl    (%rbx,%rdx,4), %r9d
    movslq  %r8d, %rdx
    movl    (%rbx,%rdx,4), %r10d
    cmpl    %r9d, %r10d
    jle     .Lsret
    movslq  %r14d, %rdx
    movl    (%rbx,%rdx,4), %ecx
    movl    %r10d, (%rbx,%rdx,4)
    movslq  %r8d, %rdx
    movl    %ecx, (%rbx,%rdx,4)
    movl    %r8d, %r14d
    jmp     .Lsift
.Lsret:
    ret

    .bss
    .align  4
h9:
    .zero   400020

    .section .note.GNU-stack,"",@progbits