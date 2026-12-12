# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1169. Invalid Transactions
    # char** invalidTransactions(char** transaction, int transactionSize, int* returnSize)
    #
    # 先把每笔交易拆成 name / time / amount / city，再两两比较：
    # amount > 1000，或同名、相隔不超过 60 分钟且城市不同，都算无效。
    .bss
    .balign 4
it_time:
    .zero 1001 * 4
it_amt:
    .zero 1001 * 4
it_name:
    .zero 16016 * 1
it_city:
    .zero 16016 * 1
    .text
    .globl invalidTransactions
invalidTransactions:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, 16(%rsp)
    xorl %ebp, %ebp
.LinvalidTransactionsparse:
    cmpl %r12d, %ebp
    jge .LinvalidTransactionspd
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rsi
    movq %rbp, %rdi
    shlq $4, %rdi
    leaq it_name(%rip), %rdi
    addq %rbp, %rdi
    # name 起点：it_name + i*16
    movq %rbp, %rax
    shlq $4, %rax
    leaq it_name(%rip), %rdi
    addq %rax, %rdi
    # 拷贝 name
.LinvalidTransactionscname:
    movzbl (%rsi), %eax
    cmpb $44, %al
    je .LinvalidTransactionscnd
    cmpb $0, %al
    je .LinvalidTransactionscnd
    movb %al, (%rdi)
    incq %rdi
    incq %rsi
    jmp .LinvalidTransactionscname
.LinvalidTransactionscnd:
    movb $0, (%rdi)
    cmpb $0, (%rsi)
    je .LinvalidTransactionspnext
    incq %rsi
    # time
    xorl %eax, %eax
.LinvalidTransactionsctime:
    movzbl (%rsi), %ecx
    cmpb $44, %cl
    je .LinvalidTransactionsctd
    cmpb $0, %cl
    je .LinvalidTransactionsctd
    imull $10, %eax, %eax
    subl $48, %ecx
    addl %ecx, %eax
    incq %rsi
    jmp .LinvalidTransactionsctime
.LinvalidTransactionsctd:
    movslq %ebp, %rdx
    leaq it_time(%rip), %rcx
    movl %eax, (%rcx,%rdx,4)
    cmpb $0, (%rsi)
    je .LinvalidTransactionspnext
    incq %rsi
    # amount
    xorl %eax, %eax
.LinvalidTransactionscamt:
    movzbl (%rsi), %ecx
    cmpb $44, %cl
    je .LinvalidTransactionscad
    cmpb $0, %cl
    je .LinvalidTransactionscad
    imull $10, %eax, %eax
    subl $48, %ecx
    addl %ecx, %eax
    incq %rsi
    jmp .LinvalidTransactionscamt
.LinvalidTransactionscad:
    movslq %ebp, %rdx
    leaq it_amt(%rip), %rcx
    movl %eax, (%rcx,%rdx,4)
    cmpb $0, (%rsi)
    je .LinvalidTransactionspnext
    incq %rsi
    # city
    movq %rbp, %rax
    shlq $4, %rax
    leaq it_city(%rip), %rdi
    addq %rax, %rdi
.LinvalidTransactionsccity:
    movzbl (%rsi), %eax
    cmpb $0, %al
    je .LinvalidTransactionsccd
    movb %al, (%rdi)
    incq %rdi
    incq %rsi
    jmp .LinvalidTransactionsccity
.LinvalidTransactionsccd:
    movb $0, (%rdi)
.LinvalidTransactionspnext:
    incl %ebp
    jmp .LinvalidTransactionsparse
.LinvalidTransactionspd:
    movl %r12d, %edi
    shll $3, %edi
    call malloc@PLT
    movq %rax, %r13
    xorl %r14d, %r14d
    xorl %ebp, %ebp
.LinvalidTransactionsiloop:
    cmpl %r12d, %ebp
    jge .LinvalidTransactionsidone
    movslq %ebp, %rax
    leaq it_amt(%rip), %rcx
    cmpl $1000, (%rcx,%rax,4)
    jg .LinvalidTransactionsbad
    xorl %r15d, %r15d
.LinvalidTransactionsjloop:
    cmpl %r12d, %r15d
    jge .LinvalidTransactionsjdone
    cmpl %ebp, %r15d
    je .LinvalidTransactionsjn
    # 同名？
    movq %rbp, %rax
    shlq $4, %rax
    leaq it_name(%rip), %rdi
    addq %rax, %rdi
    movslq %r15d, %rax
    shlq $4, %rax
    leaq it_name(%rip), %rsi
    addq %rax, %rsi
.LinvalidTransactionsscmp:
    movzbl (%rdi), %eax
    movzbl (%rsi), %ecx
    cmpb %cl, %al
    jne .LinvalidTransactionsjn
    testb %al, %al
    jz .LinvalidTransactionssames
    incq %rdi
    incq %rsi
    jmp .LinvalidTransactionsscmp
.LinvalidTransactionssames:
    # 时间差
    movslq %ebp, %rax
    leaq it_time(%rip), %rcx
    movl (%rcx,%rax,4), %eax
    movslq %r15d, %rdx
    leaq it_time(%rip), %rcx
    movl (%rcx,%rdx,4), %edx
    subl %edx, %eax
    movl %eax, %ecx
    negl %ecx
    cmovsl %eax, %ecx
    cmpl $60, %ecx
    jg .LinvalidTransactionsjn
    # 城市不同？
    movq %rbp, %rax
    shlq $4, %rax
    leaq it_city(%rip), %rdi
    addq %rax, %rdi
    movslq %r15d, %rax
    shlq $4, %rax
    leaq it_city(%rip), %rsi
    addq %rax, %rsi
.LinvalidTransactionsccmp:
    movzbl (%rdi), %eax
    movzbl (%rsi), %ecx
    cmpb %cl, %al
    jne .LinvalidTransactionsbad
    testb %al, %al
    jz .LinvalidTransactionsjn
    incq %rdi
    incq %rsi
    jmp .LinvalidTransactionsccmp
.LinvalidTransactionsjn:
    incl %r15d
    jmp .LinvalidTransactionsjloop
.LinvalidTransactionsjdone:
    jmp .LinvalidTransactionsinext
.LinvalidTransactionsbad:
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rdx
    movslq %r14d, %rcx
    movq %rdx, (%r13,%rcx,8)
    incl %r14d
.LinvalidTransactionsinext:
    incl %ebp
    jmp .LinvalidTransactionsiloop
.LinvalidTransactionsidone:
    movq 16(%rsp), %rdx
    movl %r14d, (%rdx)
    movq %r13, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

