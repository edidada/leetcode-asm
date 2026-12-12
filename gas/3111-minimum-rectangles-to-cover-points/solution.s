# LeetCode 3111. Minimum Rectangles to Cover Points
# int minRectanglesToCoverPoints(int **points, int pointsSize,
#                                int *pointsColSize, int w)
# 取出所有点的 x 坐标并升序排序，从左到右贪心：每个矩形覆盖
# [x, x + w] 内的所有点。
#
# System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize, ecx = w

    .text
    .globl  minRectanglesToCoverPoints
    .type   minRectanglesToCoverPoints, @function
minRectanglesToCoverPoints:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movl    %esi, %r12d
    movl    %ecx, %r13d
    leaq    rc_x(%rip), %rbx
    xorl    %ecx, %ecx
.Lmrc_cp:
    cmpl    %r12d, %ecx
    jge     .Lmrc_cpd
    movslq  %ecx, %rax
    movq    (%rdi,%rax,8), %rax
    movl    (%rax), %edx
    movslq  %ecx, %rax
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lmrc_cp
.Lmrc_cpd:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_i32
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lmrc_outer:
    cmpl    %r12d, %ecx
    jge     .Lmrc_done
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %r8d
    addl    %r13d, %r8d
    incl    %eax
.Lmrc_inner:
    cmpl    %r12d, %ecx
    jge     .Lmrc_done
    movslq  %ecx, %rdx
    movl    (%rbx,%rdx,4), %r9d
    cmpl    %r8d, %r9d
    jg      .Lmrc_outer
    incl    %ecx
    jmp     .Lmrc_inner
.Lmrc_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minRectanglesToCoverPoints, .-minRectanglesToCoverPoints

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
rc_x:
    .zero   400020

    .section .note.GNU-stack,"",@progbits