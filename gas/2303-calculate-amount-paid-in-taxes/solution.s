# LeetCode 2303. Calculate Amount Paid in Taxes
# double calculateTax(int **brackets, int bracketsSize, int *bracketsColSize,
#                     int income)
# 按区间累加「金额 * 税率」。用整数计算总税额的百分之一，
# 最后除以 100.0 得到 double。
#
# System V AMD64 ABI: rdi = brackets, esi = bracketsSize,
#                     rdx = bracketsColSize, ecx = income

    .text
    .globl  calculateTax
    .type   calculateTax, @function
calculateTax:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %ecx, %r14d
    xorl    %r15d, %r15d            # total hundredths
    xorl    %ebx, %ebx              # previous upper bound
    xorl    %ebp, %ebp              # bracket index

.Lct_loop:
    cmpl    %r13d, %ebp
    jge     .Lct_done
    cmpl    %ebx, %r14d
    jle     .Lct_done

    movq    (%r12,%rbp,8), %rax
    movl    (%rax), %r8d            # upper
    movl    4(%rax), %r9d           # percent

    movl    %r14d, %eax
    cmpl    %r8d, %eax
    jle     .Lct_use_income
    movl    %r8d, %eax
.Lct_use_income:
    subl    %ebx, %eax              # taxable amount in this bracket
    movslq  %eax, %rax
    movslq  %r9d, %r9
    imulq   %r9, %rax
    addq    %rax, %r15              # amount * percent

    movl    %r8d, %ebx
    cmpl    %r8d, %r14d
    jle     .Lct_done
    incl    %ebp
    jmp     .Lct_loop

.Lct_done:
    movq    %r15, %rax
    cvtsi2sdq %rax, %xmm0
    movabsq $0x4059000000000000, %rax   # 100.0
    movq    %rax, %xmm1
    divsd   %xmm1, %xmm0

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   calculateTax, .-calculateTax

    .section .note.GNU-stack,"",@progbits