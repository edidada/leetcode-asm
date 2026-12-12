# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1224. Maximum Equal Frequency
    # int maxEqualFreq(int* nums, int numsSize)
    #
    # cnt[v]   = 值 v 出现次数
    # fc[k]    = 恰好出现 k 次的值有多少个
    # maxf     = 当前最大出现次数
    # 前缀长度 len 合法当且仅当：
    #   1) maxf == 1
    #   2) fc[maxf]*maxf + 1 == len           删掉一个出现 maxf 次的值中的一个
    #   3) fc[maxf] == 1 且 fc[maxf-1]*(maxf-1) + maxf == len   把该值整组删掉
    .bss
    .balign 16
cnt_v:
    .zero 100001 * 4
fc_t:
    .zero 100002 * 4
    .text
    .globl maxEqualFreq
maxEqualFreq:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq cnt_v(%rip), %rdi
    movl $100001, %ecx
    xorl %eax, %eax
    rep stosl
    leaq fc_t(%rip), %rdi
    movl $100002, %ecx
    rep stosl
    leaq cnt_v(%rip), %r13
    leaq fc_t(%rip), %r14
    xorl %r15d, %r15d  # maxf
    xorl %r8d, %r8d  # i
    xorl %r9d, %r9d  # ans
.LmaxEqualFreql:
    cmpl %r12d, %r8d
    jge .LmaxEqualFreqdone
    movl (%rbx,%r8,4), %eax
    movl (%r13,%rax,4), %ecx
    testl %ecx, %ecx
    jz .LmaxEqualFreqnoold
    decl (%r14,%rcx,4)
.LmaxEqualFreqnoold:
    incl %ecx
    movl %ecx, (%r13,%rax,4)
    incl (%r14,%rcx,4)
    cmpl %r15d, %ecx
    jle .LmaxEqualFreqnomax
    movl %ecx, %r15d
.LmaxEqualFreqnomax:
    leal 1(%r8d), %edx  # len
    cmpl $1, %r15d
    jne .LmaxEqualFreqc2
    movl %edx, %r9d
    jmp .LmaxEqualFreqnxt
.LmaxEqualFreqc2:
    movl (%r14,%r15,4), %eax
    imull %r15d, %eax
    incl %eax
    cmpl %edx, %eax
    jne .LmaxEqualFreqc3
    movl %edx, %r9d
    jmp .LmaxEqualFreqnxt
.LmaxEqualFreqc3:
    movl (%r14,%r15,4), %eax
    cmpl $1, %eax
    jne .LmaxEqualFreqnxt
    leal -1(%r15d), %eax
    movl (%r14,%rax,4), %ecx
    imull %eax, %ecx
    addl %r15d, %ecx
    cmpl %edx, %ecx
    jne .LmaxEqualFreqnxt
    movl %edx, %r9d
.LmaxEqualFreqnxt:
    incl %r8d
    jmp .LmaxEqualFreql
.LmaxEqualFreqdone:
    movl %r9d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

