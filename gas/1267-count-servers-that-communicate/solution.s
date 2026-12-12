# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1267. Count Servers that Communicate
    # int countServers(int** grid, int gridSize, int* gridColSize)
    #
    # 统计每行每列的服务器数量；某台服务器能与别人通信当且仅当所在行或列数量 > 1。
    .bss
    .balign 16
row_c:
    .zero 256 * 4
col_c:
    .zero 256 * 4
    .text
    .globl countServers
countServers:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    leaq row_c(%rip), %rdi
    movl $256, %ecx
    xorl %eax, %eax
    rep stosl
    leaq col_c(%rip), %rdi
    movl $256, %ecx
    rep stosl
    leaq row_c(%rip), %r8
    leaq col_c(%rip), %r9
    xorl %r14d, %r14d
.LcountServersrl:
    cmpl %r12d, %r14d
    jge .LcountServerssum
    movq (%rbx,%r14,8), %rax
    xorl %r15d, %r15d
.LcountServerscl:
    cmpl %r13d, %r15d
    jge .LcountServersrn
    cmpl $1, (%rax,%r15,4)
    jne .LcountServerscn
    incl (%r8,%r14,4)
    incl (%r9,%r15,4)
.LcountServerscn:
    incl %r15d
    jmp .LcountServerscl
.LcountServersrn:
    incl %r14d
    jmp .LcountServersrl
.LcountServerssum:
    xorl %r10d, %r10d  # 答案
    xorl %r14d, %r14d
.LcountServerss1:
    cmpl %r12d, %r14d
    jge .LcountServersfin
    movq (%rbx,%r14,8), %rax
    xorl %r15d, %r15d
.LcountServerss2:
    cmpl %r13d, %r15d
    jge .LcountServerss1n
    cmpl $1, (%rax,%r15,4)
    jne .LcountServerss2n
    cmpl $2, (%r8,%r14,4)
    jge .LcountServersadd
    cmpl $2, (%r9,%r15,4)
    jl .LcountServerss2n
.LcountServersadd:
    incl %r10d
.LcountServerss2n:
    incl %r15d
    jmp .LcountServerss2
.LcountServerss1n:
    incl %r14d
    jmp .LcountServerss1
.LcountServersfin:
    movl %r10d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

