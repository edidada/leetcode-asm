# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1376. Time Needed to Inform All Employees
    # int numOfMinutes(int n, int headID, int* manager, int managerSize,
    #                  int* informTime, int informTimeSize)
    #
    # 按 manager 建树，从 headID 做 BFS，累计到达每个节点的时间，取最大值。
    .bss
    .balign 16
ch76:
    .zero 100005 * 4
nx76:
    .zero 100005 * 4
q76:
    .zero 100005 * 4
tm76:
    .zero 100005 * 4
    .text
    .globl numOfMinutes
numOfMinutes:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, (%rsp)
    movl %esi, %r12d  # headID
    movq %rdx, %rbx  # manager
    movq %r8, %r13  # informTime
    leaq ch76(%rip), %rdi
    movl $100005, %ecx
    movl $-1, %eax
    rep stosl
    xorl %r14d, %r14d  # i
.LnumOfMinutesb:
    cmpl (%rsp), %r14d
    jge .LnumOfMinutesbd
    cmpl %r12d, %r14d
    je .LnumOfMinutesbn
    movslq %r14d, %rax
    movslq (%rbx,%rax,4), %rcx
    leaq ch76(%rip), %rsi
    movl (%rsi,%rcx,4), %edx
    leaq nx76(%rip), %r8
    movl %edx, (%r8,%rax,4)
    movl %r14d, (%rsi,%rcx,4)
.LnumOfMinutesbn:
    incl %r14d
    jmp .LnumOfMinutesb
.LnumOfMinutesbd:
    # BFS
    leaq q76(%rip), %r8
    leaq tm76(%rip), %r9
    movl %r12d, (%r8)
    movl $0, (%r9,%r12,4)
    xorl %r10d, %r10d  # head
    movl $1, %r11d  # tail
    xorl %r15d, %r15d  # 答案
.LnumOfMinutesbfs:
    cmpl %r11d, %r10d
    jge .LnumOfMinutesfin
    movslq (%r8,%r10,4), %rax
    incl %r10d
    movslq %eax, %rdx
    movl (%r9,%rdx,4), %ecx  # 到达时间
    cmpl %r15d, %ecx
    jle .LnumOfMinutesnc
    movl %ecx, %r15d
.LnumOfMinutesnc:
    movl (%r13,%rdx,4), %esi  # 通知耗时
    addl %esi, %ecx  # 子树到达时间
    leaq ch76(%rip), %rsi
    movl (%rsi,%rdx,4), %edi
.LnumOfMinutesch:
    cmpl $-1, %edi
    je .LnumOfMinutesbfs
    movslq %edi, %rdi
    movl %ecx, (%r9,%rdi,4)
    movl %edi, (%r8,%r11,4)
    incl %r11d
    leaq nx76(%rip), %rsi
    movl (%rsi,%rdi,4), %edi
    jmp .LnumOfMinutesch
.LnumOfMinutesfin:
    movl %r15d, %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

