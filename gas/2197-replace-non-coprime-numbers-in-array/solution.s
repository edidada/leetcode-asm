# LeetCode 2197. Replace Non-Coprime Numbers in Array
# int *replaceNonCoprimes(int *nums, int numsSize, int *returnSize)
# 用栈模拟：新元素与栈顶的最大公约数大于 1 时，两者替换为它们的
# 最小公倍数，并继续与新的栈顶比较；否则压栈。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  replaceNonCoprimes
    .type   replaceNonCoprimes, @function
replaceNonCoprimes:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdx, %rbp              # returnSize
    leaq    rnc_stack(%rip), %rbx
    movl    %esi, %r12d             # n
    xorl    %r13d, %r13d            # 栈顶
    xorl    %r14d, %r14d            # i

.Lrn_loop:
    cmpl    %r12d, %r14d
    jge     .Lrn_done

    movslq  (%rdi,%r14,4), %r10     # x

.Lrn_merge:
    testl   %r13d, %r13d
    jz      .Lrn_push
    movslq  -4(%rbx,%r13,4), %r11    # t = 栈顶

    # gcd(t, x)，结果放在 r8
    movq    %r11, %r8
    movq    %r10, %r9
.Lrn_gcd:
    testq   %r9, %r9
    jz      .Lrn_gcd_done
    movq    %r8, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %r9, %r8
    movq    %rdx, %r9
    jmp     .Lrn_gcd
.Lrn_gcd_done:
    cmpq    $1, %r8
    jle     .Lrn_push               # 互质，保留栈顶

    # x = (t / gcd) * x
    movq    %r11, %rax
    xorl    %edx, %edx
    divq    %r8
    imulq   %r10, %rax
    movq    %rax, %r10
    decl    %r13d
    jmp     .Lrn_merge

.Lrn_push:
    movl    %r10d, (%rbx,%r13,4)
    incl    %r13d
    incl    %r14d
    jmp     .Lrn_loop

.Lrn_done:
    movl    %r13d, (%rbp)
    movq    %rbx, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   replaceNonCoprimes, .-replaceNonCoprimes

    .bss
    .align  4
rnc_stack:
    .zero   400000

    .section .note.GNU-stack,"",@progbits