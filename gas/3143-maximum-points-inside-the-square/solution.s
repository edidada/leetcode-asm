# LeetCode 3143. Maximum Points Inside the Square
# int maxPointsInsideSquare(int **points, int pointsSize, int *pointsColSize, char *s)
# 把点按到原点的切比雪夫距离 d = max(|x|, |y|) 打包排序，
# 依次把距离相同的点作为一组。用 26 位掩码记录已出现的标签：
# 若某组内部标签重复，或与更小距离的标签冲突，则这一组及之后都不能包含，
# 之前的点数就是答案。
#
# System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize, rcx = s

    .text
    .globl  maxPointsInsideSquare
    .type   maxPointsInsideSquare, @function
maxPointsInsideSquare:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # points
    movl    %esi, %r13d             # n
    movq    %rcx, %r14              # s
    leaq    pts_keys(%rip), %rbx
    xorl    %r15d, %r15d
.Lmps_build:
    cmpl    %r13d, %r15d
    jge     .Lmps_sort
    movq    (%r12,%r15,8), %rax
    movslq  (%rax), %r8
    movslq  4(%rax), %r9
    movq    %r8, %r10
    sarq    $63, %r10
    xorq    %r10, %r8
    subq    %r10, %r8               # |x|
    movq    %r9, %r10
    sarq    $63, %r10
    xorq    %r10, %r9
    subq    %r10, %r9               # |y|
    cmpq    %r9, %r8
    jge     .Lmps_have_d
    movq    %r9, %r8
.Lmps_have_d:
    shlq    $5, %r8
    movzbl  (%r14,%r15), %eax
    subl    $97, %eax               # 'a'
    orq     %rax, %r8               # key = (d << 5) | tag
    movq    %r8, (%rbx,%r15,8)
    incl    %r15d
    jmp     .Lmps_build
.Lmps_sort:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Lsort_qwords
    xorl    %ebx, %ebx              # 已处理点数
    xorl    %r15d, %r15d            # 已使用的标签掩码
    xorl    %r14d, %r14d            # 答案
.Lmps_group:
    cmpl    %r13d, %ebx
    jge     .Lmps_done
    leaq    pts_keys(%rip), %r8
    movq    (%r8,%rbx,8), %r9
    shrq    $5, %r9                 # 当前组的距离
    xorl    %r10d, %r10d            # 组内标签掩码
    xorl    %r11d, %r11d            # 组内点数
    xorl    %r12d, %r12d            # 组内重复标记
.Lmps_gloop:
    cmpl    %r13d, %ebx
    jge     .Lmps_gend
    movq    (%r8,%rbx,8), %rax
    movq    %rax, %rcx
    shrq    $5, %rcx
    cmpq    %r9, %rcx
    jne     .Lmps_gend
    andl    $31, %eax               # tag
    btl     %eax, %r10d
    jc      .Lmps_dup
    btsl    %eax, %r10d
    jmp     .Lmps_gnext
.Lmps_dup:
    movl    $1, %r12d
.Lmps_gnext:
    incl    %r11d
    incl    %ebx
    jmp     .Lmps_gloop
.Lmps_gend:
    testl   %r12d, %r12d
    jnz     .Lmps_done
    testl   %r15d, %r10d
    jnz     .Lmps_done
    orl     %r10d, %r15d
    addl    %r11d, %r14d
    jmp     .Lmps_group
.Lmps_done:
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxPointsInsideSquare, .-maxPointsInsideSquare

# 自底向上归并排序，rdi = 数组，rsi = 元素个数。
.Lsort_qwords:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13
    leaq    pts_tmp(%rip), %r14
    movl    $1, %r15d               # width
.Lsq_outer:
    cmpq    %r13, %r15
    jge     .Lsq_done
    xorl    %ebx, %ebx              # start
.Lsq_pass:
    cmpq    %r13, %rbx
    jge     .Lsq_pass_done
    movq    %rbx, %r8
    addq    %r15, %r8
    cmpq    %r13, %r8
    jbe     .Lsq_mid_ok
    movq    %r13, %r8               # mid = min(start+width, n)
.Lsq_mid_ok:
    leaq    (%rbx,%r15,2), %r9
    cmpq    %r13, %r9
    jbe     .Lsq_end_ok
    movq    %r13, %r9               # end = min(start+2*width, n)
.Lsq_end_ok:
    movq    %rbx, %r10              # 左指针
    movq    %r8, %r11               # 右指针
    movq    %rbx, %rcx              # 输出指针
.Lsq_merge:
    cmpq    %r8, %r10
    jae     .Lsq_take_right
    cmpq    %r9, %r11
    jae     .Lsq_take_left
    movq    (%r12,%r10,8), %rax
    movq    (%r12,%r11,8), %rdx
    cmpq    %rdx, %rax
    jbe     .Lsq_take_left
.Lsq_take_right:
    cmpq    %r9, %r11
    jae     .Lsq_merge_done
    movq    (%r12,%r11,8), %rax
    incq    %r11
    movq    %rax, (%r14,%rcx,8)
    incq    %rcx
    jmp     .Lsq_merge
.Lsq_take_left:
    cmpq    %r8, %r10
    jae     .Lsq_merge_done
    movq    (%r12,%r10,8), %rax
    incq    %r10
    movq    %rax, (%r14,%rcx,8)
    incq    %rcx
    jmp     .Lsq_merge
.Lsq_merge_done:
    movq    %rbx, %rax
.Lsq_copy:
    cmpq    %r9, %rax
    jge     .Lsq_copy_done
    movq    (%r14,%rax,8), %rdx
    movq    %rdx, (%r12,%rax,8)
    incq    %rax
    jmp     .Lsq_copy
.Lsq_copy_done:
    movq    %r9, %rbx
    jmp     .Lsq_pass
.Lsq_pass_done:
    shlq    $1, %r15
    jmp     .Lsq_outer
.Lsq_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  8
pts_keys:
    .zero   800040
pts_tmp:
    .zero   800040

    .section .note.GNU-stack,"",@progbits