# LeetCode 32. Longest Valid Parentheses
# int longestValidParentheses(char *s)
#
# 栈存下标，先压哨兵 -1：
#   '(' 压栈；')' 弹栈，弹空则把当前下标压回去当作新的分界，
#   否则用 i - stk[top-1] 更新答案。
#
# System V AMD64 ABI: rdi = s

    .bss
    .align 8
.Lstk:
    .zero 131072

    .text
    .globl longestValidParentheses
    .type longestValidParentheses, @function
longestValidParentheses:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    xorl    %r13d, %r13d            # n
.Llen:
    cmpb    $0, (%r12,%r13)
    je      .Llen_done
    incl    %r13d
    jmp     .Llen
.Llen_done:

    leaq    .Lstk(%rip), %rbx
    movl    $-1, (%rbx)
    movl    $1, %r15d               # top
    xorl    %r14d, %r14d            # ans
    xorl    %ecx, %ecx              # i

.Lloop:
    cmpl    %r13d, %ecx
    jge     .Ldone
    movslq  %ecx, %rax
    movzbl  (%r12,%rax,1), %edx
    cmpb    $40, %dl                # '('
    jne     .Lclose

    movl    %ecx, (%rbx,%r15,4)
    incl    %r15d
    jmp     .Lnext

.Lclose:
    decl    %r15d
    testl   %r15d, %r15d
    jnz     .Lcalc
    movl    %ecx, (%rbx)            # 栈空：把 i 当作新分界
    movl    $1, %r15d
    jmp     .Lnext
.Lcalc:
    movl    %r15d, %eax
    decl    %eax
    movl    (%rbx,%rax,4), %edx
    movl    %ecx, %eax
    subl    %edx, %eax
    cmpl    %r14d, %eax
    jle     .Lnext
    movl    %eax, %r14d

.Lnext:
    incl    %ecx
    jmp     .Lloop

.Ldone:
    movl    %r14d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size longestValidParentheses, .-longestValidParentheses

    .section .note.GNU-stack,"",@progbits
