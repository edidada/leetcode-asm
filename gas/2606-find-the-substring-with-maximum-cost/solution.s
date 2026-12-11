# LeetCode 2606. Find the Substring With Maximum Cost
# int maximumCostSubstring(char *s, char *chars, int *vals, int valsSize)
# 先建立字母价值表，然后用 Kadane 算法求最大子数组和（空子串价值为 0）。
#
# System V AMD64 ABI: rdi = s, rsi = chars, rdx = vals, ecx = valsSize

    .text
    .globl  maximumCostSubstring
    .type   maximumCostSubstring, @function
maximumCostSubstring:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13
    movq    %rdx, %r14
    movl    %ecx, %r15d
    leaq    mcs_value(%rip), %rbx

    # 默认价值 a=1, b=2, ..., z=26
    xorl    %ecx, %ecx
.Lmcs_defaults:
    cmpl    $26, %ecx
    jge     .Lmcs_overrides
    leal    1(%rcx), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmcs_defaults

.Lmcs_overrides:
    xorl    %ecx, %ecx
.Lmcs_over_loop:
    cmpl    %r15d, %ecx
    jge     .Lmcs_kadane
    movzbl  (%r13,%rcx), %eax
    subl    $97, %eax               # 'a'
    movl    (%r14,%rcx,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lmcs_over_loop

.Lmcs_kadane:
    xorl    %r8d, %r8d              # index
    xorl    %r9d, %r9d              # best
    xorl    %r10d, %r10d            # current
.Lmcs_loop:
    movzbl  (%r12,%r8), %eax
    testl   %eax, %eax
    jz      .Lmcs_done
    subl    $97, %eax               # 'a'
    movl    (%rbx,%rax,4), %eax
    addl    %eax, %r10d
    testl   %r10d, %r10d
    jns     .Lmcs_positive
    xorl    %r10d, %r10d
.Lmcs_positive:
    cmpl    %r9d, %r10d
    jle     .Lmcs_next
    movl    %r10d, %r9d
.Lmcs_next:
    incq    %r8
    jmp     .Lmcs_loop

.Lmcs_done:
    movl    %r9d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumCostSubstring, .-maximumCostSubstring

    .bss
    .align  4
mcs_value:
    .zero   104

    .section .note.GNU-stack,"",@progbits