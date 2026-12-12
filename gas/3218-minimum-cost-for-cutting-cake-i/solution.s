# LeetCode 3218. Minimum Cost for Cutting Cake I
# int minimumCost(int m, int n, int *horizontalCut, int horizontalCutSize,
#                 int *verticalCut, int verticalCutSize)
# 排序后从大到小贪心切割：切横线时乘当前竖块数，切竖线时乘当前横块数。
# 大代价的切法应尽早进行，以减少它被重复计算的次数。
#
# System V AMD64 ABI: edi = m, esi = n, rdx = horizontalCut,
#                     ecx = horizontalCutSize, r8 = verticalCut,
#                     r9d = verticalCutSize, 返回值 eax

    .text
    .globl  minimumCost
    .type   minimumCost, @function
minimumCost:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdx, %rbx              # 横向切割源
    movq    %r8, %rbp               # 纵向切割源
    movl    %ecx, %r14d             # 横向数量
    movl    %r9d, %r15d             # 纵向数量
    leaq    cc_h(%rip), %r12
    leaq    cc_v(%rip), %r13

    leaq    cc_h(%rip), %rdi
    movl    $100000, %ecx
    xorl    %eax, %eax
    cld
    rep stosl
    leaq    cc_v(%rip), %rdi
    movl    $100000, %ecx
    xorl    %eax, %eax
    rep stosl

    xorl    %ecx, %ecx
.Lcc_copy_h:
    cmpl    %r14d, %ecx
    jge     .Lcc_copy_v_init
    movl    (%rbx,%rcx,4), %eax
    movl    %eax, (%r12,%rcx,4)
    incl    %ecx
    jmp     .Lcc_copy_h
.Lcc_copy_v_init:
    xorl    %ecx, %ecx
.Lcc_copy_v:
    cmpl    %r15d, %ecx
    jge     .Lcc_sort
    movl    (%rbp,%rcx,4), %eax
    movl    %eax, (%r13,%rcx,4)
    incl    %ecx
    jmp     .Lcc_copy_v
.Lcc_sort:
    movq    %r12, %rdi
    movl    %r14d, %esi
    call    .Lcc_hs_sort
    movq    %r13, %rdi
    movl    %r15d, %esi
    call    .Lcc_hs_sort

    movl    %r14d, %ebx
    decl    %ebx                    # 横向下标
    movl    %r15d, %ebp
    decl    %ebp                    # 纵向下标
    movl    $1, %r8d                # 横块数
    movl    $1, %r9d                # 竖块数
    xorl    %eax, %eax              # 总代价
.Lcc_greedy:
    testl   %ebx, %ebx
    js      .Lcc_only_v
    testl   %ebp, %ebp
    js      .Lcc_take_h
    movl    (%r12,%rbx,4), %edx
    cmpl    (%r13,%rbp,4), %edx
    jg      .Lcc_take_h
.Lcc_take_v:
    movl    (%r13,%rbp,4), %edx
    movslq  %edx, %rdx
    movslq  %r8d, %r10
    imulq   %r10, %rdx
    addq    %rdx, %rax
    incl    %r9d
    decl    %ebp
    jmp     .Lcc_greedy
.Lcc_only_v:
    testl   %ebp, %ebp
    js      .Lcc_done
    jmp     .Lcc_take_v
.Lcc_take_h:
    movl    (%r12,%rbx,4), %edx
    movslq  %edx, %rdx
    movslq  %r9d, %r10
    imulq   %r10, %rdx
    addq    %rdx, %rax
    incl    %r8d
    decl    %ebx
    jmp     .Lcc_greedy
.Lcc_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumCost, .-minimumCost

# 堆排序：升序排列 int 数组
# rdi = base, esi = n
.Lcc_hs_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %r12d, %r13d
    shrl    $1, %r13d
.Lcc_build:
    testl   %r13d, %r13d
    jz      .Lcc_extract_init
    decl    %r13d
    movq    %rbx, %rdi
    movl    %r12d, %esi
    movl    %r13d, %edx
    call    .Lcc_hs_sift
    jmp     .Lcc_build
.Lcc_extract_init:
    movl    %r12d, %r13d
    decl    %r13d
.Lcc_extract:
    cmpl    $0, %r13d
    jle     .Lcc_hdone
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lcc_hs_sift
    decl    %r13d
    jmp     .Lcc_extract
.Lcc_hdone:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lcc_hs_sift:
    movl    %edx, %r8d
.Lcc_sloop:
    movl    %r8d, %r9d
    addl    %r9d, %r9d
    incl    %r9d
    cmpl    %esi, %r9d
    jge     .Lcc_sret
    movl    %r9d, %r10d
    movl    %r9d, %r11d
    incl    %r11d
    cmpl    %esi, %r11d
    jge     .Lcc_cmp
    movl    (%rdi,%r11,4), %eax
    cmpl    (%rdi,%r9,4), %eax
    jle     .Lcc_cmp
    movl    %r11d, %r10d
.Lcc_cmp:
    movl    (%rdi,%r10,4), %eax
    cmpl    (%rdi,%r8,4), %eax
    jle     .Lcc_sret
    movl    (%rdi,%r8,4), %ecx
    movl    %eax, (%rdi,%r8,4)
    movl    %ecx, (%rdi,%r10,4)
    movl    %r10d, %r8d
    jmp     .Lcc_sloop
.Lcc_sret:
    ret

    .bss
    .align  8
cc_h:
    .zero   400000
cc_v:
    .zero   400000

    .section .note.GNU-stack,"",@progbits