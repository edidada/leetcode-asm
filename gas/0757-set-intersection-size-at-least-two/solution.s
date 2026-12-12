# LeetCode 757. Set Intersection Size At Least Two
# int intersectionSizeTwo(int **intervals, int intervalsSize, int *intervalsColSize)
# 区间按右端点升序排序，贪心维护已选的两个最大点 p1 < p2：
#   l <= p1 已满足；l <= p2 只需补右端点；否则补 r-1 与 r。
#
# System V AMD64 ABI: rdi = intervals, esi = n, rdx = colSize

    .text
    .globl  intersectionSizeTwo
    .type   intersectionSizeTwo, @function
intersectionSizeTwo:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    si_rows(%rip), %rbx

    xorl    %ecx, %ecx
.Lsi_copy:
    cmpl    %r13d, %ecx
    jge     .Lsi_sortinit
    movslq  %ecx, %rax
    movq    (%r12,%rax,8), %rdx
    movq    %rdx, (%rbx,%rax,8)
    incl    %ecx
    jmp     .Lsi_copy

.Lsi_sortinit:
    movl    $1, %r8d
.Lsi_sout:
    cmpl    %r13d, %r8d
    jge     .Lsi_greedy
    movslq  %r8d, %rax
    movq    (%rbx,%rax,8), %r9
    movl    4(%r9), %r10d           # 右端点
    movl    %r8d, %ecx
.Lsi_shift:
    testl   %ecx, %ecx
    jle     .Lsi_place
    movslq  %ecx, %rax
    movq    -8(%rbx,%rax,8), %r11
    movl    4(%r11), %edi
    cmpl    %r10d, %edi
    jle     .Lsi_place
    movq    %r11, (%rbx,%rax,8)
    decl    %ecx
    jmp     .Lsi_shift
.Lsi_place:
    movslq  %ecx, %rax
    movq    %r9, (%rbx,%rax,8)
    incl    %r8d
    jmp     .Lsi_sout

.Lsi_greedy:
    xorl    %eax, %eax              # 计数
    movl    $-1, %r8d               # p1
    movl    $-1, %r9d               # p2
    xorl    %ecx, %ecx
.Lsi_loop:
    cmpl    %r13d, %ecx
    jge     .Lsi_done
    movslq  %ecx, %rdx
    movq    (%rbx,%rdx,8), %rdx
    movl    (%rdx), %r10d           # l
    movl    4(%rdx), %r11d          # r
    cmpl    %r8d, %r10d
    jle     .Lsi_next               # 已有两点都在区间内
    cmpl    %r9d, %r10d
    jg      .Lsi_addtwo
    # 只缺一个点：补 r
    addl    $1, %eax
    movl    %r9d, %r8d
    movl    %r11d, %r9d
    jmp     .Lsi_next
.Lsi_addtwo:
    addl    $2, %eax
    movl    %r11d, %r8d
    decl    %r8d
    movl    %r11d, %r9d
.Lsi_next:
    incl    %ecx
    jmp     .Lsi_loop
.Lsi_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   intersectionSizeTwo, .-intersectionSizeTwo

    .bss
    .align  8
si_rows:
    .zero   800000

    .section .note.GNU-stack,"",@progbits
