# LeetCode 3194. Minimum Average of Smallest and Largest Elements
# double minimumAverage(int *nums, int numsSize)
# 排序后取首尾配对，求平均值的最小值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 xmm0

    .text
    .globl  minimumAverage
    .type   minimumAverage, @function
minimumAverage:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    leaq    ma_v(%rip), %rbx
    movl    %esi, %r12d
    xorl    %ecx, %ecx
.Lma_cp:
    cmpl    %r12d, %ecx
    jge     .Lma_cpd
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lma_cp
.Lma_cpd:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_i32
    movl    $0x7fffffff, %r8d
    xorl    %ecx, %ecx
    movl    %r12d, %r13d
    sarl    $1, %r13d
.Lma_lp:
    cmpl    %r13d, %ecx
    jge     .Lma_lpd
    movl    %r12d, %eax
    decl    %eax
    subl    %ecx, %eax
    cltq
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %edx
    addl    (%rbx,%rax,4), %edx
    cmpl    %r8d, %edx
    jge     .Lma_n
    movl    %edx, %r8d
.Lma_n:
    incl    %ecx
    jmp     .Lma_lp
.Lma_lpd:
    cvtsi2sdl %r8d, %xmm0
    movl    $2, %eax
    cvtsi2sdl %eax, %xmm1
    divsd   %xmm1, %xmm0
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minimumAverage, .-minimumAverage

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
    call    .Lsi_sift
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
    call    .Lsi_sift
    decl    %r13d
    jmp     .Lsi_sort
.Lsi_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lsi_sift:
    movl    %r14d, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %r15d, %eax
    jge     .Lsi_sret
    movl    %eax, %r8d
    leal    1(%rax), %ecx
    cmpl    %r15d, %ecx
    jge     .Lsi_noc
    movslq  %eax, %rdx
    movl    (%rbx,%rdx,4), %r9d
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %r10d
    cmpl    %r9d, %r10d
    jle     .Lsi_noc
    movl    %ecx, %r8d
.Lsi_noc:
    movslq  %r14d, %rdx
    movl    (%rbx,%rdx,4), %r9d
    movslq  %r8d, %rdx
    movl    (%rbx,%rdx,4), %r10d
    cmpl    %r9d, %r10d
    jle     .Lsi_sret
    movslq  %r14d, %rdx
    movl    (%rbx,%rdx,4), %ecx
    movl    %r10d, (%rbx,%rdx,4)
    movslq  %r8d, %rdx
    movl    %ecx, (%rbx,%rdx,4)
    movl    %r8d, %r14d
    jmp     .Lsi_sift
.Lsi_sret:
    ret

    .bss
    .align  4
ma_v:
    .zero   4020

    .section .note.GNU-stack,"",@progbits