# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3556. Sum of Largest Prime Substrings
    # long long sumOfLargestPrimes(char *s)
    # s 长度不超过 10。枚举所有子串并转成整数，判断质数，维护最大的 3 个不同质数。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl sumOfLargestPrimes
sumOfLargestPrimes:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # s
    xorl %r13d, %r13d
.LsumOfLargestPrimeslen:
    cmpb $0, (%r12,%r13,1)
    je .LsumOfLargestPrimeslen_done
    incl %r13d
    jmp .LsumOfLargestPrimeslen
.LsumOfLargestPrimeslen_done:
    xorq %r14, %r14  # 第一大
    xorq %r15, %r15  # 第二大
    xorq %rbx, %rbx  # 第三大
    xorl %ebp, %ebp  # 起始位置
.LsumOfLargestPrimesstart:
    cmpl %r13d, %ebp
    jge .LsumOfLargestPrimesdone
    xorl %eax, %eax  # 当前子串数值
    movl %ebp, %esi  # 结束位置
.LsumOfLargestPrimesinner:
    cmpl %r13d, %esi
    jge .LsumOfLargestPrimesnext_start
    movslq %esi, %rdx
    movzbl (%r12,%rdx,1), %edx
    subl $48, %edx
    imulq $10, %rax, %rax
    addq %rdx, %rax
    movl %esi, (%rsp)  # 保存结束位置
    movq %rax, 8(%rsp)  # 保存候选值
    cmpq $2, %rax
    jl .LsumOfLargestPrimescont
    call sp_isprime
    testl %eax, %eax
    jz .LsumOfLargestPrimescont
    movq 8(%rsp), %rax
    # 去重
    cmpq %r14, %rax
    je .LsumOfLargestPrimescont
    cmpq %r15, %rax
    je .LsumOfLargestPrimescont
    cmpq %rbx, %rax
    je .LsumOfLargestPrimescont
    # 插入最大的三个
    cmpq %r14, %rax
    jle .LsumOfLargestPrimestry_second
    movq %r15, %rbx
    movq %r14, %r15
    movq %rax, %r14
    jmp .LsumOfLargestPrimescont
.LsumOfLargestPrimestry_second:
    cmpq %r15, %rax
    jle .LsumOfLargestPrimestry_third
    movq %r15, %rbx
    movq %rax, %r15
    jmp .LsumOfLargestPrimescont
.LsumOfLargestPrimestry_third:
    cmpq %rbx, %rax
    jle .LsumOfLargestPrimescont
    movq %rax, %rbx
.LsumOfLargestPrimescont:
    movq 8(%rsp), %rax  # 恢复子串数值
    movl (%rsp), %esi
    incl %esi
    jmp .LsumOfLargestPrimesinner
.LsumOfLargestPrimesnext_start:
    incl %ebp
    jmp .LsumOfLargestPrimesstart
.LsumOfLargestPrimesdone:
    movq %r14, %rax
    addq %r15, %rax
    addq %rbx, %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # rax = x，返回 eax = 1 表示质数，0 表示非质数。
    # 破坏 rax, rcx, rdx, rsi（调用者已把候选值保存到栈上）。
sp_isprime:
    cmpq $2, %rax
    jl .Lsp_isprimeno
    je .Lsp_isprimeyes
    testq $1, %rax
    jz .Lsp_isprimeno
    movq $3, %rcx
.Lsp_isprimeloop:
    movq %rcx, %rdx
    imulq %rdx, %rdx
    cmpq %rax, %rdx
    ja .Lsp_isprimeyes
    movq %rax, %rsi
    xorl %edx, %edx
    divq %rcx
    testq %rdx, %rdx
    jz .Lsp_isprimeno
    movq %rsi, %rax
    addq $2, %rcx
    jmp .Lsp_isprimeloop
.Lsp_isprimeyes:
    movl $1, %eax
    ret
.Lsp_isprimeno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

