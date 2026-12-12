# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3628. Maximum Number of Subsequences After One Inserting
    # long long numOfSubsequences(char *s)
    # 统计原串中 "LCT" 子序列个数 base，再计算插入一个字符能带来的最大增量：
    #   插入 'L'：增量 = 后缀中的 "CT" 子序列数，最大为全串 "CT" 数；
    #   插入 'C'：增量 = 某位置左侧 L 数 * 右侧 T 数，扫描取最大；
    #   插入 'T'：增量 = 前缀中的 "LC" 子序列数，最大为全串 "LC" 数。
    # 答案为 base + max(三种增量)。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl numOfSubsequences
numOfSubsequences:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    # 求长度
    xorl %ecx, %ecx
.LnumOfSubsequenceslen:
    cmpb $0, (%rdi,%rcx,1)
    je .LnumOfSubsequenceslen_done
    incl %ecx
    jmp .LnumOfSubsequenceslen
.LnumOfSubsequenceslen_done:
    movl %ecx, %ebp  # n
    # base = #"LCT"，同时得到 #"LC"
    xorl %ecx, %ecx
    xorq %r8, %r8  # l
    xorq %r9, %r9  # lc
    xorq %r12, %r12  # base
.LnumOfSubsequencesbase:
    cmpl %ebp, %ecx
    jge .LnumOfSubsequencesbase_done
    movb (%rdi,%rcx,1), %al
    cmpb $76, %al
    je .LnumOfSubsequencesb_l
    cmpb $67, %al
    je .LnumOfSubsequencesb_c
    cmpb $84, %al
    je .LnumOfSubsequencesb_t
    jmp .LnumOfSubsequencesb_next
.LnumOfSubsequencesb_l:
    incq %r8
    jmp .LnumOfSubsequencesb_next
.LnumOfSubsequencesb_c:
    addq %r8, %r9
    jmp .LnumOfSubsequencesb_next
.LnumOfSubsequencesb_t:
    addq %r9, %r12
.LnumOfSubsequencesb_next:
    incl %ecx
    jmp .LnumOfSubsequencesbase
.LnumOfSubsequencesbase_done:
    movq %r9, %r13  # #"LC"
    # #"CT" 与 T 的总数
    xorl %ecx, %ecx
    xorq %r8, %r8  # c
    xorq %r14, %r14  # #"CT"
    xorq %rbx, %rbx  # total T
.LnumOfSubsequencesct:
    cmpl %ebp, %ecx
    jge .LnumOfSubsequencesct_done
    movb (%rdi,%rcx,1), %al
    cmpb $67, %al
    je .LnumOfSubsequencesct_c
    cmpb $84, %al
    je .LnumOfSubsequencesct_t
    jmp .LnumOfSubsequencesct_next
.LnumOfSubsequencesct_c:
    incq %r8
    jmp .LnumOfSubsequencesct_next
.LnumOfSubsequencesct_t:
    addq %r8, %r14
    incq %rbx
.LnumOfSubsequencesct_next:
    incl %ecx
    jmp .LnumOfSubsequencesct
.LnumOfSubsequencesct_done:
    # 插入 'C' 的最大增量：max(leftL * rightT)
    xorl %ecx, %ecx
    xorq %r8, %r8  # left L
    movq %rbx, %r9  # right T
    xorq %r15, %r15  # best
.LnumOfSubsequencespos:
    cmpl %ebp, %ecx
    jg .LnumOfSubsequencespos_done
    movq %r8, %rax
    imulq %r9, %rax
    cmpq %r15, %rax
    jle .LnumOfSubsequencespos_keep
    movq %rax, %r15
.LnumOfSubsequencespos_keep:
    cmpl %ebp, %ecx
    jge .LnumOfSubsequencespos_next
    movb (%rdi,%rcx,1), %al
    cmpb $76, %al
    jne .LnumOfSubsequencespos_t
    incq %r8
.LnumOfSubsequencespos_t:
    cmpb $84, %al
    jne .LnumOfSubsequencespos_next
    decq %r9
.LnumOfSubsequencespos_next:
    incl %ecx
    jmp .LnumOfSubsequencespos
.LnumOfSubsequencespos_done:
    # maxgain = max(best, #LC, #CT)
    cmpq %r15, %r13
    jle .LnumOfSubsequencesno_lc
    movq %r13, %r15
.LnumOfSubsequencesno_lc:
    cmpq %r15, %r14
    jle .LnumOfSubsequencesfin
    movq %r14, %r15
.LnumOfSubsequencesfin:
    movq %r12, %rax
    addq %r15, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

