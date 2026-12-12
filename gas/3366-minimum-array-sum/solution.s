# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3366. Minimum Array Sum
    # int minArraySum(int *nums, int numsSize, int k, int op1, int op2)
    # 三维 DP 的滚动版本：dp[j][l] 表示处理到当前元素、已用 j 次操作 1 和
    # l 次操作 2 时的最小和。每个元素可选择不用、只用操作 1、只用操作 2、
    # 或两种都用（分别尝试两种先后顺序）。
    #
    # System V AMD64 ABI: rdi = nums, esi = n, edx = k, ecx = op1, r8d = op2
    .bss
    .balign 4
ms_prev:
    .zero 10201 * 4
ms_curr:
    .zero 10201 * 4
    .text
    .globl minArraySum
minArraySum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movl %ecx, %r15d  # op1
    movl %r8d, %ebx  # op2
    leal 1(%rbx), %ebp  # stride = op2 + 1
    # total = (op1 + 1) * stride
    movl %r15d, %r10d
    incl %r10d
    imull %ebp, %r10d
    leaq ms_prev(%rip), %rdi
    movl $1000000000, %eax
    movl %r10d, %ecx
    rep stosl
    leaq ms_curr(%rip), %rdi
    xorl %eax, %eax
    movl %r10d, %ecx
    rep stosl
    leaq ms_prev(%rip), %rax
    movl $0, (%rax)  # 一个元素都没处理时和为 0
    movq %rax, (%rsp)  # prev
    leaq ms_curr(%rip), %rax
    movq %rax, 8(%rsp)  # curr
    movl %ebp, 24(%rsp)  # stride
    movl $0, 16(%rsp)  # i
.LminArraySumitem_loop:
    movl 16(%rsp), %eax
    cmpl %r13d, %eax
    jge .LminArraySumitems_done
    movl (%r12,%rax,4), %ecx  # x
    movl %ecx, 20(%rsp)
    movl %ecx, %eax
    incl %eax
    shrl $1, %eax
    movl %eax, 32(%rsp)  # ceil(x / 2)
    subl %r14d, %ecx
    movl %ecx, 36(%rsp)  # x - k
    xorl %r8d, %r8d  # j
.LminArraySumj_loop:
    cmpl %r15d, %r8d
    jg .LminArraySumj_done
    xorl %r9d, %r9d  # l
.LminArraySuml_loop:
    cmpl %ebx, %r9d
    jg .LminArraySuml_done
    movl %r8d, %eax
    imull %ebp, %eax
    addl %r9d, %eax
    movl %eax, %edx  # idx
    movq (%rsp), %rsi  # prev
    movl (%rsi,%rdx,4), %r10d
    addl 20(%rsp), %r10d  # 不使用操作
    # 只用操作 1
    testl %r8d, %r8d
    jz .LminArraySumno_op1
    movl %r8d, %eax
    decl %eax
    imull %ebp, %eax
    addl %r9d, %eax
    movl (%rsi,%rax,4), %r11d
    addl 32(%rsp), %r11d
    cmpl %r10d, %r11d
    cmovll %r11d, %r10d
.LminArraySumno_op1:
    # 只用操作 2
    testl %r9d, %r9d
    jz .LminArraySumno_op2
    movl 36(%rsp), %eax
    testl %eax, %eax
    js .LminArraySumno_op2
    movl %r8d, %eax
    imull %ebp, %eax
    addl %r9d, %eax
    decl %eax
    movl (%rsi,%rax,4), %r11d
    addl 36(%rsp), %r11d
    cmpl %r10d, %r11d
    cmovll %r11d, %r10d
.LminArraySumno_op2:
    # 两种操作都用
    testl %r8d, %r8d
    jz .LminArraySumno_both
    testl %r9d, %r9d
    jz .LminArraySumno_both
    movl %r8d, %eax
    decl %eax
    imull %ebp, %eax
    addl %r9d, %eax
    decl %eax  # (j-1)*stride + (l-1)
    # 先操作 1，再操作 2
    movl 32(%rsp), %r11d
    cmpl %r14d, %r11d
    jl .LminArraySumboth_second
    addl (%rsi,%rax,4), %r11d
    subl %r14d, %r11d
    cmpl %r10d, %r11d
    cmovll %r11d, %r10d
.LminArraySumboth_second:
    # 先操作 2，再操作 1
    movl 36(%rsp), %r11d
    testl %r11d, %r11d
    js .LminArraySumno_both
    incl %r11d
    shrl $1, %r11d  # ceil((x-k)/2)
    addl (%rsi,%rax,4), %r11d
    cmpl %r10d, %r11d
    cmovll %r11d, %r10d
.LminArraySumno_both:
    movq 8(%rsp), %rdi  # curr
    movl %r10d, (%rdi,%rdx,4)
    incl %r9d
    jmp .LminArraySuml_loop
.LminArraySuml_done:
    incl %r8d
    jmp .LminArraySumj_loop
.LminArraySumj_done:
    # 交换 prev / curr
    movq (%rsp), %rax
    movq 8(%rsp), %rdx
    movq %rdx, (%rsp)
    movq %rax, 8(%rsp)
    incl 16(%rsp)
    jmp .LminArraySumitem_loop
.LminArraySumitems_done:
    movl %r15d, %eax
    incl %eax
    imull %ebp, %eax
    movl %eax, %r9d  # total
    movq (%rsp), %rsi  # 最终的 prev
    movl $1000000000, %r10d
    xorl %ecx, %ecx
.LminArraySummin_loop:
    cmpl %r9d, %ecx
    jge .LminArraySummin_done
    movl (%rsi,%rcx,4), %eax
    cmpl %r10d, %eax
    cmovll %eax, %r10d
    incl %ecx
    jmp .LminArraySummin_loop
.LminArraySummin_done:
    movl %r10d, %eax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

