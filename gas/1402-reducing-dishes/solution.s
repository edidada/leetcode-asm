# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1402. Reducing Dishes
    # int maxSatisfaction(int* satisfaction, int satisfactionSize)
    #
    # 升序排序后从大到小累加：维护后缀和 s 与累计值 acc，
    # 每一步 acc += s，取历史最大值（等价于枚举「取末尾 k 个」）。
    .text
cmp2:
    movl (%rdi), %eax
    subl (%rsi), %eax
    ret
    .globl maxSatisfaction
maxSatisfaction:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rbx, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp2(%rip), %rcx
    call qsort@PLT
    xorl %r13d, %r13d  # 后缀和
    xorl %r14d, %r14d  # 累计
    xorl %r15d, %r15d  # 答案
    movl %r12d, %ecx
    decl %ecx
.LmaxSatisfactionl:
    testl %ecx, %ecx
    js .LmaxSatisfactionfin
    movslq %ecx, %rax
    addl (%rbx,%rax,4), %r13d
    addl %r13d, %r14d
    cmpl %r15d, %r14d
    jle .LmaxSatisfactionn
    movl %r14d, %r15d
.LmaxSatisfactionn:
    decl %ecx
    jmp .LmaxSatisfactionl
.LmaxSatisfactionfin:
    movl %r15d, %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

