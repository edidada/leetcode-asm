# LeetCode 3107. Minimum Operations to Make Median of Array Equal to K
# long long minOperationsToMakeMedianK(int *nums, int numsSize, int k)
# 排序后以中位数为界：中位数大于 k 就把左半部分大于 k 的元素降到 k，
# 小于 k 就把右半部分小于 k 的元素升到 k。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

    .text
    .globl  minOperationsToMakeMedianK
    .type   minOperationsToMakeMedianK, @function
minOperationsToMakeMedianK:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movl    %esi, %r12d
    movslq  %edx, %r13
    leaq    m9(%rip), %rbx
    xorl    %ecx, %ecx
.Lmmk_cp:
    cmpl    %r12d, %ecx
    jge     .Lmmk_cpd
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lmmk_cp
.Lmmk_cpd:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_i32
    movl    %r12d, %r14d
    sarl    $1, %r14d
    movslq  %r14d, %rdx
    movslq  (%rbx,%rdx,4), %r8
    xorl    %eax, %eax
    cmpq    %r13, %r8
    jg      .Lmmk_big
    jl      .Lmmk_small
    jmp     .Lmmk_done
.Lmmk_big:
    xorl    %ecx, %ecx
.Lmmk_b1:
    cmpl    %r14d, %ecx
    jg      .Lmmk_done
    movslq  %ecx, %rdx
    movslq  (%rbx,%rdx,4), %r8
    subq    %r13, %r8
    jle     .Lmmk_b1n
    addq    %r8, %rax
.Lmmk_b1n:
    incl    %ecx
    jmp     .Lmmk_b1
.Lmmk_small:
    movl    %r14d, %ecx
.Lmmk_s1:
    cmpl    %r12d, %ecx
    jge     .Lmmk_done
    movslq  %ecx, %rdx
    movslq  (%rbx,%rdx,4), %r8
    movq    %r13, %r9
    subq    %r8, %r9
    jle     .Lmmk_s1n
    addq    %r9, %rax
.Lmmk_s1n:
    incl    %ecx
    jmp     .Lmmk_s1
.Lmmk_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minOperationsToMakeMedianK, .-minOperationsToMakeMedianK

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
m9:
    .zero   400020

    .section .note.GNU-stack,"",@progbits