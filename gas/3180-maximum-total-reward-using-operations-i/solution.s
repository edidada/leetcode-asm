# LeetCode 3180. Maximum Total Reward Using Operations I
# int maxTotalReward(int *rewardValues, int *rewardValuesSize)
# 排序后做 0/1 可达性背包：s 可达且 s < v 时，s + v 也可达。
# 最后返回最大的可达值。
#
# System V AMD64 ABI: rdi = rewardValues, esi = rewardValuesSize

    .text
    .globl  maxTotalReward
    .type   maxTotalReward, @function
maxTotalReward:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    leaq    rv_v(%rip), %rbx
    movl    %esi, %r12d
    xorl    %ecx, %ecx
.Lmr_cp:
    cmpl    %r12d, %ecx
    jge     .Lmr_cpd
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lmr_cp
.Lmr_cpd:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_i32
    leaq    rv_r(%rip), %r13
    movq    %r13, %rdi
    movl    $4005, %ecx
    xorl    %eax, %eax
    cld
    rep stosb
    movb    $1, (%r13)
    xorl    %r8d, %r8d
.Lmr_vl:
    cmpl    %r12d, %r8d
    jge     .Lmr_vd
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %r9d
    xorl    %ecx, %ecx
.Lmr_sl:
    cmpl    %r9d, %ecx
    jge     .Lmr_sd
    movslq  %ecx, %rax
    cmpb    $0, (%r13,%rax)
    je      .Lmr_sn
    leal    (%rcx,%r9), %edx
    movslq  %edx, %rdx
    movb    $1, (%r13,%rdx)
.Lmr_sn:
    incl    %ecx
    jmp     .Lmr_sl
.Lmr_sd:
    incl    %r8d
    jmp     .Lmr_vl
.Lmr_vd:
    movl    $4004, %ecx
.Lmr_fd:
    cmpl    $0, %ecx
    jl      .Lmr_fdend
    movslq  %ecx, %rax
    cmpb    $0, (%r13,%rax)
    jne     .Lmr_fdend
    decl    %ecx
    jmp     .Lmr_fd
.Lmr_fdend:
    movl    %ecx, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxTotalReward, .-maxTotalReward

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
rv_v:
    .zero   8020
rv_r:
    .zero   4005

    .section .note.GNU-stack,"",@progbits