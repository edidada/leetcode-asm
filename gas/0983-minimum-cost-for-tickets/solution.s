# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 983. Minimum Cost For Tickets
    # int mincostTickets(int* days, int daysSize, int* costs, int costsSize)
    #
    # dp[d] = 前 d 天的最小花费。非出行日 dp[d]=dp[d-1]；
    # 出行日取 dp[d-1]+c1、dp[max(0,d-7)]+c7、dp[max(0,d-30)]+c30 的最小值。
    .bss
    .balign 4
dp:
    .zero 366 * 4
trav:
    .zero 366 * 1
    .text
    .globl mincostTickets
mincostTickets:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    leaq trav(%rip), %rdi
    xorl %eax, %eax
    movl $366, %ecx
    rep stosb
    xorl %r14d, %r14d
.LmincostTicketsmk:
    cmpl %r12d, %r14d
    jge .LmincostTicketsmkd
    movslq %r14d, %rax
    movl (%rbx,%rax,4), %eax
    movslq %eax, %rdx
    leaq trav(%rip), %rcx
    movb $1, (%rcx,%rdx,1)
    incl %r14d
    jmp .LmincostTicketsmk
.LmincostTicketsmkd:
    movl $0, dp(%rip)
    movl $1, %r15d
.LmincostTicketsdl:
    cmpl $365, %r15d
    jg .LmincostTicketsdld
    movslq %r15d, %r8
    leaq trav(%rip), %rsi
    cmpb $0, (%rsi,%r8,1)
    jne .LmincostTicketstv
    leaq dp(%rip), %rsi
    movl -4(%rsi,%r8,4), %eax
    movl %eax, (%rsi,%r8,4)
    jmp .LmincostTicketsdn
.LmincostTicketstv:
    leaq dp(%rip), %rsi
    movl -4(%rsi,%r8,4), %eax
    addl (%r13), %eax
    movl %r15d, %r9d
    subl $7, %r9d
    jns .LmincostTicketsa7
    xorl %r9d, %r9d
.LmincostTicketsa7:
    movslq %r9d, %r9
    movl (%rsi,%r9,4), %ecx
    addl 4(%r13), %ecx
    cmpl %eax, %ecx
    jge .LmincostTicketsa30
    movl %ecx, %eax
.LmincostTicketsa30:
    movl %r15d, %r9d
    subl $30, %r9d
    jns .LmincostTicketsb30
    xorl %r9d, %r9d
.LmincostTicketsb30:
    movslq %r9d, %r9
    movl (%rsi,%r9,4), %ecx
    addl 8(%r13), %ecx
    cmpl %eax, %ecx
    jge .LmincostTicketsst
    movl %ecx, %eax
.LmincostTicketsst:
    movl %eax, (%rsi,%r8,4)
.LmincostTicketsdn:
    incl %r15d
    jmp .LmincostTicketsdl
.LmincostTicketsdld:
    leaq dp(%rip), %rsi
    movl 1460(%rsi), %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

