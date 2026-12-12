# LeetCode 3113. Find the Number of Subarrays Where Boundary Elements Are Maximum
# long long numberOfSubarrays(int *nums, int numsSize)
# 单调栈维护当前最大值的候选起点。新元素弹出更小的栈顶；与栈顶相等时
# 该值可贡献的次数加一，否则入栈（计数为 1）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  numberOfSubarrays
    .type   numberOfSubarrays, @function
numberOfSubarrays:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movl    %esi, %r12d
    leaq    nb_v(%rip), %rbx
    leaq    nb_c(%rip), %r13
    xorl    %r14d, %r14d            # 栈顶
    xorl    %r8d, %r8d              # 答案
    xorl    %ecx, %ecx
.Lnb_lp:
    cmpl    %r12d, %ecx
    jge     .Lnb_done
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
.Lnb_pop:
    testl   %r14d, %r14d
    jz      .Lnb_push
    movl    %r14d, %eax
    decl    %eax
    cltq
    cmpl    %edx, (%rbx,%rax,4)
    jge     .Lnb_cmp
    decl    %r14d
    jmp     .Lnb_pop
.Lnb_cmp:
    movl    %r14d, %eax
    decl    %eax
    cltq
    cmpl    %edx, (%rbx,%rax,4)
    jne     .Lnb_push
    incl    (%r13,%rax,4)
    movslq  (%r13,%rax,4), %r9
    addq    %r9, %r8
    jmp     .Lnb_nxt
.Lnb_push:
    movl    %r14d, %eax
    cltq
    movl    %edx, (%rbx,%rax,4)
    movl    $1, (%r13,%rax,4)
    incl    %r14d
    incq    %r8
.Lnb_nxt:
    incl    %ecx
    jmp     .Lnb_lp
.Lnb_done:
    movq    %r8, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numberOfSubarrays, .-numberOfSubarrays

    .bss
    .align  4
nb_v:
    .zero   400020
nb_c:
    .zero   400020

    .section .note.GNU-stack,"",@progbits