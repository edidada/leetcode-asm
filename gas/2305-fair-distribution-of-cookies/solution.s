# LeetCode 2305. Fair Distribution of Cookies
# int distributeCookies(int *cookies, int cookiesSize, int k)
# 回溯把每块饼干分给某个孩子，维护每个孩子当前分到的总量以及
# 全局最小化的最大值（分支限界剪枝）。
#
# System V AMD64 ABI: rdi = cookies, esi = cookiesSize, edx = k

    .text
# 参数：rdi = cookies, esi = n, edx = k, ecx = index, r8d = current max
.Ldc_dfs:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d
    movl    %ecx, %r15d
    movl    %r8d, %ebx

    cmpl    %r13d, %r15d
    jge     .Ldc_leaf

    xorl    %ebp, %ebp              # child
.Ldc_child_loop:
    cmpl    %r14d, %ebp
    jge     .Ldc_done

    leaq    dc_sums(%rip), %r11
    movl    (%r11,%rbp,4), %eax
    movl    (%r12,%r15,4), %edx
    addl    %edx, %eax
    movl    %ebx, %r10d
    cmpl    %r10d, %eax
    jle     .Ldc_no_new_max
    movl    %eax, %r10d
.Ldc_no_new_max:
    cmpl    dc_best(%rip), %r10d
    jge     .Ldc_next_child

    movl    %eax, (%r11,%rbp,4)
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r14d, %edx
    leal    1(%r15), %ecx
    movl    %r10d, %r8d
    call    .Ldc_dfs

    leaq    dc_sums(%rip), %r11
    movl    (%r11,%rbp,4), %eax
    movl    (%r12,%r15,4), %edx
    subl    %edx, %eax
    movl    %eax, (%r11,%rbp,4)

.Ldc_next_child:
    incl    %ebp
    jmp     .Ldc_child_loop

.Ldc_leaf:
    cmpl    dc_best(%rip), %ebx
    jge     .Ldc_done
    movl    %ebx, dc_best(%rip)

.Ldc_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .globl  distributeCookies
    .type   distributeCookies, @function
distributeCookies:
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d

    leaq    dc_sums(%rip), %rdi
    xorl    %eax, %eax
    movl    %r14d, %ecx
    cld
    rep stosl
    movl    $0x7fffffff, dc_best(%rip)

    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r14d, %edx
    xorl    %ecx, %ecx
    xorl    %r8d, %r8d
    call    .Ldc_dfs
    movl    dc_best(%rip), %eax

    popq    %r14
    popq    %r13
    popq    %r12
    ret
    .size   distributeCookies, .-distributeCookies

    .bss
    .align  4
dc_sums:
    .zero   32
dc_best:
    .zero   4

    .section .note.GNU-stack,"",@progbits