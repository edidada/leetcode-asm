# LeetCode 3219. Minimum Cost for Cutting Cake II
# long long minimumCost(int m, int n, int *horizontalCut, int horizontalCutSize,
#                       int *verticalCut, int verticalCutSize)
# 与 3218 相同的降序贪心，但总代价使用 64 位整数累加。
#
# System V AMD64 ABI: edi = m, esi = n, rdx = horizontalCut,
#                     ecx = horizontalCutSize, r8 = verticalCut,
#                     r9d = verticalCutSize, 返回值 rax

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

    movq    %rdx, %rbx
    movq    %r8, %rbp
    movl    %ecx, %r14d
    movl    %r9d, %r15d
    leaq    cd2_h(%rip), %r12
    leaq    cd2_v(%rip), %r13

    leaq    cd2_h(%rip), %rdi
    movl    $100000, %ecx
    xorl    %eax, %eax
    cld
    rep stosl
    leaq    cd2_v(%rip), %rdi
    movl    $100000, %ecx
    xorl    %eax, %eax
    rep stosl

    xorl    %ecx, %ecx
.Lcd2_copy_h:
    cmpl    %r14d, %ecx
    jge     .Lcd2_copy_v_init
    movl    (%rbx,%rcx,4), %eax
    movl    %eax, (%r12,%rcx,4)
    incl    %ecx
    jmp     .Lcd2_copy_h
.Lcd2_copy_v_init:
    xorl    %ecx, %ecx
.Lcd2_copy_v:
    cmpl    %r15d, %ecx
    jge     .Lcd2_sort
    movl    (%rbp,%rcx,4), %eax
    movl    %eax, (%r13,%rcx,4)
    incl    %ecx
    jmp     .Lcd2_copy_v
.Lcd2_sort:
    movq    %r12, %rdi
    movl    %r14d, %esi
    call    .Lcd2_hs_sort
    movq    %r13, %rdi
    movl    %r15d, %esi
    call    .Lcd2_hs_sort

    movl    %r14d, %ebx
    decl    %ebx
    movl    %r15d, %ebp
    decl    %ebp
    movl    $1, %r8d
    movl    $1, %r9d
    xorq    %rax, %rax
.Lcd2_greedy:
    testl   %ebx, %ebx
    js      .Lcd2_only_v
    testl   %ebp, %ebp
    js      .Lcd2_take_h
    movl    (%r12,%rbx,4), %edx
    cmpl    (%r13,%rbp,4), %edx
    jg      .Lcd2_take_h
.Lcd2_take_v:
    movl    (%r13,%rbp,4), %edx
    movslq  %edx, %rdx
    movslq  %r8d, %r10
    imulq   %r10, %rdx
    addq    %rdx, %rax
    incl    %r9d
    decl    %ebp
    jmp     .Lcd2_greedy
.Lcd2_only_v:
    testl   %ebp, %ebp
    js      .Lcd2_done
    jmp     .Lcd2_take_v
.Lcd2_take_h:
    movl    (%r12,%rbx,4), %edx
    movslq  %edx, %rdx
    movslq  %r9d, %r10
    imulq   %r10, %rdx
    addq    %rdx, %rax
    incl    %r8d
    decl    %ebx
    jmp     .Lcd2_greedy
.Lcd2_done:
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
.Lcd2_hs_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %r12d, %r13d
    shrl    $1, %r13d
.Lcd2_build:
    testl   %r13d, %r13d
    jz      .Lcd2_extract_init
    decl    %r13d
    movq    %rbx, %rdi
    movl    %r12d, %esi
    movl    %r13d, %edx
    call    .Lcd2_hs_sift
    jmp     .Lcd2_build
.Lcd2_extract_init:
    movl    %r12d, %r13d
    decl    %r13d
.Lcd2_extract:
    cmpl    $0, %r13d
    jle     .Lcd2_hdone
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lcd2_hs_sift
    decl    %r13d
    jmp     .Lcd2_extract
.Lcd2_hdone:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lcd2_hs_sift:
    movl    %edx, %r8d
.Lcd2_sloop:
    movl    %r8d, %r9d
    addl    %r9d, %r9d
    incl    %r9d
    cmpl    %esi, %r9d
    jge     .Lcd2_sret
    movl    %r9d, %r10d
    movl    %r9d, %r11d
    incl    %r11d
    cmpl    %esi, %r11d
    jge     .Lcd2_cmp
    movl    (%rdi,%r11,4), %eax
    cmpl    (%rdi,%r9,4), %eax
    jle     .Lcd2_cmp
    movl    %r11d, %r10d
.Lcd2_cmp:
    movl    (%rdi,%r10,4), %eax
    cmpl    (%rdi,%r8,4), %eax
    jle     .Lcd2_sret
    movl    (%rdi,%r8,4), %ecx
    movl    %eax, (%rdi,%r8,4)
    movl    %ecx, (%rdi,%r10,4)
    movl    %r10d, %r8d
    jmp     .Lcd2_sloop
.Lcd2_sret:
    ret

    .bss
    .align  8
cd2_h:
    .zero   400000
cd2_v:
    .zero   400000

    .section .note.GNU-stack,"",@progbits