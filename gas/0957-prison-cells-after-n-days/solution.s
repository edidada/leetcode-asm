# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 957. Prison Cells After N Days
    # int* prisonAfterNDays(int* cells, int cellsSize, int n, int* returnSize)
    #
    # 8 格压成 8 位状态，记录每个状态首次出现的步数；发现重复即得周期，
    # 剩余步数取模后继续推进（n 可达 1e9）。
    .bss
    .balign 4
cur:
    .zero 8 * 4
nxt:
    .zero 8 * 4
first:
    .zero 256 * 4
    .text
    .globl prisonAfterNDays
prisonAfterNDays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d  # n
    movq %rcx, %r14  # returnSize
    leaq cur(%rip), %rdi
    xorl %ecx, %ecx
.LprisonAfterNDayscp:
    cmpl %r12d, %ecx
    jge .LprisonAfterNDayscpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LprisonAfterNDayscp
.LprisonAfterNDayscpd:
    leaq first(%rip), %rdi
    movl $-1, %eax
    movl $256, %ecx
.LprisonAfterNDaysz:
    movl %eax, (%rdi)
    addq $4, %rdi
    decl %ecx
    jnz .LprisonAfterNDaysz
    call .LprisonAfterNDaysencode
    movslq %eax, %rcx
    leaq first(%rip), %rdi
    movl $0, (%rdi,%rcx,4)
    xorl %r15d, %r15d  # 已走步数
    xorl %ebp, %ebp
.LprisonAfterNDaysloop:
    cmpl %r13d, %r15d
    jge .LprisonAfterNDaysout
    call .LprisonAfterNDaysadvance  # eax = 新状态编码
    incl %r15d
    movslq %eax, %rcx
    leaq first(%rip), %rdi
    movl (%rdi,%rcx,4), %edx
    testl %edx, %edx
    js .LprisonAfterNDaysfresh
    # 周期 = step - first
    movl %r15d, %r8d
    subl %edx, %r8d
    movl %r13d, %eax
    subl %r15d, %eax
    xorl %edx, %edx
    movl %r8d, %ecx
    divl %ecx
    movl %edx, %ebp
.LprisonAfterNDaystail:
    testl %ebp, %ebp
    jz .LprisonAfterNDaysout
    call .LprisonAfterNDaysadvance
    decl %ebp
    jmp .LprisonAfterNDaystail
.LprisonAfterNDaysfresh:
    movl %r15d, (%rdi,%rcx,4)
    jmp .LprisonAfterNDaysloop
.LprisonAfterNDaysout:
    movl $8, (%r14)
    leaq cur(%rip), %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # 计算 nxt = f(cur)，再把 cur <- nxt；返回新 cur 的 8 位编码（eax）
.LprisonAfterNDaysencode:
    leaq nxt(%rip), %rdi
    xorl %eax, %eax
    xorl %ecx, %ecx
.LprisonAfterNDaysenc:
    cmpl $8, %ecx
    jge .LprisonAfterNDaysencd
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %edx
    testl %edx, %edx
    jz .LprisonAfterNDaysencn
    movl $1, %edx
    shll %cl, %edx
    orl %edx, %eax
.LprisonAfterNDaysencn:
    incl %ecx
    jmp .LprisonAfterNDaysenc
.LprisonAfterNDaysencd:
    ret
.LprisonAfterNDaysadvance:
    leaq nxt(%rip), %rdi
    movl $0, (%rdi)
    movl $0, 28(%rdi)
    movl $1, %ecx
.LprisonAfterNDaysmid:
    cmpl $7, %ecx
    jge .LprisonAfterNDaysmidd
    movl %ecx, %eax
    decl %eax
    movslq %eax, %rax
    leaq cur(%rip), %rsi
    movl (%rsi,%rax,4), %edx
    movl %ecx, %eax
    incl %eax
    movslq %eax, %rax
    xorl (%rsi,%rax,4), %edx
    xorl $1, %edx
    movslq %ecx, %rax
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LprisonAfterNDaysmid
.LprisonAfterNDaysmidd:
    xorl %ecx, %ecx
.LprisonAfterNDaysmv:
    cmpl $8, %ecx
    jge .LprisonAfterNDaysmvd
    movslq %ecx, %rax
    leaq nxt(%rip), %rsi
    movl (%rsi,%rax,4), %edx
    leaq cur(%rip), %rsi
    movl %edx, (%rsi,%rax,4)
    incl %ecx
    jmp .LprisonAfterNDaysmv
.LprisonAfterNDaysmvd:
    jmp .LprisonAfterNDaysencode
    .section .note.GNU-stack,"",@progbits

