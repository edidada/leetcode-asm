# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2151. Maximum Good People Based on Statements
    # int maximumGood(int** statements, int statementsSize, int* statementsColSize)
    #
    # n <= 15，枚举「好人集合」掩码，校验所有好人的每句话是否与假设一致。
    .text
    .globl maximumGood
maximumGood:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %r12d, %ecx
    movl $1, %r13d
    shll %cl, %r13d  # 1<<n
    xorl %r14d, %r14d  # best
    xorl %ebp, %ebp  # mask
.LmaximumGoodmask:
    cmpl %r13d, %ebp
    jge .LmaximumGooddone
    xorl %r15d, %r15d  # i
.LmaximumGoodci:
    cmpl %r12d, %r15d
    jge .LmaximumGoodokmask
    movl %ebp, %eax
    movl %r15d, %ecx
    shrl %cl, %eax
    testl $1, %eax
    jz .LmaximumGoodnexti
    movslq %r15d, %rax
    movq (%rbx,%rax,8), %r8  # 第 i 行
    xorl %r9d, %r9d  # j
.LmaximumGoodcj:
    cmpl %r12d, %r9d
    jge .LmaximumGoodnexti
    movslq %r9d, %rax
    movl (%r8,%rax,4), %r10d  # 声明
    cmpl $2, %r10d
    je .LmaximumGoodnextj
    movl %ebp, %eax
    movl %r9d, %ecx
    shrl %cl, %eax
    andl $1, %eax  # j 是否好人
    cmpl $1, %r10d
    jne .LmaximumGoodsaybad
    testl %eax, %eax
    jz .LmaximumGoodbadmask
    jmp .LmaximumGoodnextj
.LmaximumGoodsaybad:
    testl %eax, %eax
    jnz .LmaximumGoodbadmask
.LmaximumGoodnextj:
    incl %r9d
    jmp .LmaximumGoodcj
.LmaximumGoodnexti:
    incl %r15d
    jmp .LmaximumGoodci
.LmaximumGoodbadmask:
    incl %ebp
    jmp .LmaximumGoodmask
.LmaximumGoodokmask:
    # 统计位数
    movl %ebp, %eax
    xorl %ecx, %ecx
.LmaximumGoodpc:
    testl %eax, %eax
    jz .LmaximumGoodpcd
    movl %eax, %edx
    andl $1, %edx
    addl %edx, %ecx
    shrl $1, %eax
    jmp .LmaximumGoodpc
.LmaximumGoodpcd:
    cmpl %r14d, %ecx
    jle .LmaximumGoodnxm
    movl %ecx, %r14d
.LmaximumGoodnxm:
    incl %ebp
    jmp .LmaximumGoodmask
.LmaximumGooddone:
    movl %r14d, %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

