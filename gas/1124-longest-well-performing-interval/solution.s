# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1124. Longest Well-Performing Interval
    # int longestWPI(int* hours, int hoursSize)
    #
    # 把 ">8 小时" 记 +1、否则记 -1，得到前缀和 pre[0..n]。
    # 前缀和每次只走一步，所以对每个 j，只要找到最小的 i 使 pre[i] == pre[j]-1，
    # 它就是所有满足 pre[i] < pre[j] 的 i 里最小的那个，j-i 即答案候选。
    # first[v] 记录前缀和 v 第一次出现的下标（v 偏移 n 后作为数组下标）。
    .bss
    .balign 4
wpi_first:
    .zero 20012 * 4
    .text
    .globl longestWPI
longestWPI:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq wpi_first(%rip), %r13
    movl $20012, %ecx
    movl $-1, %eax
    leaq wpi_first(%rip), %rdi
    rep stosl
    movslq %r12d, %rax
    movl $0, (%r13,%rax,4)
    xorl %r14d, %r14d
    xorl %r15d, %r15d
    movl $1, %ebp
.LlongestWPIloop:
    cmpl %r12d, %ebp
    jg .LlongestWPIdone
    movslq %ebp, %rax
    movl -4(%rbx,%rax,4), %edx
    cmpl $8, %edx
    jle .LlongestWPIneg
    incl %r14d
    jmp .LlongestWPIstore
.LlongestWPIneg:
    decl %r14d
.LlongestWPIstore:
    leal (%r14d,%r12d,1), %eax
    movslq %eax, %rax
    cmpl $-1, (%r13,%rax,4)
    jne .LlongestWPItry
    movl %ebp, (%r13,%rax,4)
.LlongestWPItry:
    testl %r14d, %r14d
    jle .LlongestWPIlook
    movl %ebp, %eax
    cmpl %r15d, %eax
    jle .LlongestWPIlook
    movl %eax, %r15d
.LlongestWPIlook:
    leal -1(%r14d,%r12d,1), %eax
    testl %eax, %eax
    js .LlongestWPInext
    movslq %eax, %rax
    movl (%r13,%rax,4), %edx
    cmpl $-1, %edx
    je .LlongestWPInext
    movl %ebp, %eax
    subl %edx, %eax
    cmpl %r15d, %eax
    jle .LlongestWPInext
    movl %eax, %r15d
.LlongestWPInext:
    incl %ebp
    jmp .LlongestWPIloop
.LlongestWPIdone:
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

