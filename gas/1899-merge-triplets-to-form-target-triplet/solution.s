# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1899. Merge Triplets to Form Target Triplet
    # bool mergeTriplets(int** triplets, int tripletsSize, int* tripletsColSize, int* target, int targetSize)
    #
    # 只允许用到不超过 target 对应分量的三元组；标记三个分量是否都能被凑出来。
    .text
    .globl mergeTriplets
mergeTriplets:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # triplets
    movl %esi, %r12d  # n
    movq %rcx, %r13  # target
    xorl %r14d, %r14d  # 位掩码：1/2/4 表示对应分量命中
    xorl %ecx, %ecx
.LmergeTripletsl:
    cmpl %r12d, %ecx
    jge .LmergeTripletsld
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx  # 行指针
    movslq (%rdx), %r8  # a
    movslq 4(%rdx), %r9  # b
    movslq 8(%rdx), %r10  # c
    movslq (%r13), %r11  # ta
    cmpq %r11, %r8
    jg .LmergeTripletsn
    movslq 4(%r13), %r11  # tb
    cmpq %r11, %r9
    jg .LmergeTripletsn
    movslq 8(%r13), %r11  # tc
    cmpq %r11, %r10
    jg .LmergeTripletsn
    movslq (%r13), %r11
    cmpq %r11, %r8
    jne .LmergeTripletsb
    orl $1, %r14d
.LmergeTripletsb:
    movslq 4(%r13), %r11
    cmpq %r11, %r9
    jne .LmergeTripletsc
    orl $2, %r14d
.LmergeTripletsc:
    movslq 8(%r13), %r11
    cmpq %r11, %r10
    jne .LmergeTripletsn
    orl $4, %r14d
.LmergeTripletsn:
    incl %ecx
    jmp .LmergeTripletsl
.LmergeTripletsld:
    xorl %eax, %eax
    cmpl $7, %r14d
    jne .LmergeTripletsret
    movl $1, %eax
.LmergeTripletsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

