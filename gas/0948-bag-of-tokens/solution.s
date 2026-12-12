# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 948. Bag of Tokens
    # int bagOfTokensScore(int* tokens, int tokensSize, int power)
    #
    # 排序后双指针：能量够就正面朝上换分（花最小能量），否则若有分就背面朝上换能量（拿最大能量）。
    .text
    .globl bagOfTokensScore
bagOfTokensScore:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d  # power
    # 插入排序
    movl $1, %ecx
.LbagOfTokensScoresi:
    cmpl %r12d, %ecx
    jge .LbagOfTokensScoresid
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx  # 待插入值
    movl %ecx, %r8d
    decl %r8d
.LbagOfTokensScoresj:
    testl %r8d, %r8d
    js .LbagOfTokensScoreplace
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %r9d
    cmpl %edx, %r9d
    jle .LbagOfTokensScoreplace
    movl %edx, %edx
    movl %r8d, %eax
    incl %eax
    movslq %eax, %rax
    movl %r9d, (%rbx,%rax,4)
    decl %r8d
    jmp .LbagOfTokensScoresj
.LbagOfTokensScoreplace:
    movl %r8d, %eax
    incl %eax
    movslq %eax, %rax
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LbagOfTokensScoresi
.LbagOfTokensScoresid:
    xorl %r14d, %r14d  # score
    xorl %r15d, %r15d  # best
    xorl %r8d, %r8d  # 左指针
    movl %r12d, %r9d
    decl %r9d  # 右指针
.LbagOfTokensScoreloop:
    cmpl %r9d, %r8d
    jg .LbagOfTokensScoredone
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %edx, %r13d
    jl .LbagOfTokensScoredown
    subl %edx, %r13d
    incl %r14d
    incl %r8d
    cmpl %r15d, %r14d
    jle .LbagOfTokensScoreloop
    movl %r14d, %r15d
    jmp .LbagOfTokensScoreloop
.LbagOfTokensScoredown:
    testl %r14d, %r14d
    jz .LbagOfTokensScoredone
    cmpl %r9d, %r8d
    jge .LbagOfTokensScoredone
    movslq %r9d, %rax
    movl (%rbx,%rax,4), %edx
    addl %edx, %r13d
    decl %r14d
    decl %r9d
    jmp .LbagOfTokensScoreloop
.LbagOfTokensScoredone:
    cmpl %r15d, %r14d
    jle .LbagOfTokensScoreret
    movl %r14d, %r15d
.LbagOfTokensScoreret:
    movl %r15d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

