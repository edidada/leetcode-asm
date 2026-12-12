# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1223. Dice Roll Simulation
    # int dieSimulator(int n, int* rollMax, int rollMaxSize)
    #
    # dp[f][k] = 以面 f 结束、且 f 连续出现 k 次的方案数（k <= rollMax[f] <= 15）。
    # 每一步：new[f][1] = total - sum_k dp[f][k]（换面）；new[f][k+1] += dp[f][k]（继续同面）
    .bss
    .balign 8
ds_cur:
    .zero 96 * 4
ds_nxt:
    .zero 96 * 4
    .text
    .globl dieSimulator
dieSimulator:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, (%rsp)  # n
    movq %rsi, 8(%rsp)  # rollMax
    movq $1000000007, %r12
    # dp 清零
    leaq ds_cur(%rip), %rdi
    movl $96, %ecx
    xorl %eax, %eax
    rep stosl
    # 第一个骰子：每个面连续 1 次
    leaq ds_cur(%rip), %rdi
    xorl %ecx, %ecx
.LdieSimulatori1:
    cmpl $6, %ecx
    jge .LdieSimulatori1d
    movl %ecx, %eax
    shll $4, %eax
    incl %eax
    cdqe 
    movl $1, (%rdi,%rax,4)
    incl %ecx
    jmp .LdieSimulatori1
.LdieSimulatori1d:
    movl $1, %r13d  # step
.LdieSimulatorl:
    movl (%rsp), %eax
    cmpl %eax, %r13d
    jge .LdieSimulatordone
    # total = sum dp
    leaq ds_cur(%rip), %rdi
    xorq %r14, %r14
    xorl %ecx, %ecx
.LdieSimulators1:
    cmpl $96, %ecx
    jge .LdieSimulators1d
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %eax
    addq %rax, %r14
    incl %ecx
    jmp .LdieSimulators1
.LdieSimulators1d:
    movq %r14, %rax
    xorl %edx, %edx
    divq %r12
    movq %rdx, %r14  # total mod
    # 清空 nxt
    leaq ds_nxt(%rip), %rdi
    movl $96, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %ebx, %ebx  # f
.LdieSimulatorf1:
    cmpl $6, %ebx
    jge .LdieSimulatorf1d
    leaq ds_cur(%rip), %rdi
    movl %ebx, %eax
    shll $4, %eax
    cdqe 
    addq $0, %rdi
    movq %rax, %rbp  # f*16
    # sumf = sum_k dp[f][k], k=1..15
    xorq %r15, %r15
    movl $1, %ecx
.LdieSimulators2:
    cmpl $16, %ecx
    jge .LdieSimulators2d
    movslq %ecx, %rax
    addq %rbp, %rax
    movl (%rdi,%rax,4), %eax
    addq %rax, %r15
    incl %ecx
    jmp .LdieSimulators2
.LdieSimulators2d:
    movq %r15, %rax
    xorl %edx, %edx
    divq %r12
    movq %rdx, %r15  # sumf mod
    # new[f][1] = (total - sumf) mod
    movq %r14, %rax
    subq %r15, %rax
    jns .LdieSimulatorpos
    addq %r12, %rax
.LdieSimulatorpos:
    leaq ds_nxt(%rip), %rdi
    movq %rbp, %rcx
    incq %rcx
    movl %eax, (%rdi,%rcx,4)
    # new[f][k+1] = dp[f][k]，k < rollMax[f]
    movq 8(%rsp), %rsi
    movslq %ebx, %rcx
    movl (%rsi,%rcx,4), %ecx  # rollMax[f]
    movl $1, %edx
.LdieSimulators3:
    cmpl %ecx, %edx
    jge .LdieSimulators3d
    leaq ds_cur(%rip), %rdi
    movl %edx, %eax
    addq %rbp, %rax
    movl (%rdi,%rax,4), %eax
    leaq ds_nxt(%rip), %rdi
    movq %rbp, %rsi
    addq %rdx, %rsi
    incq %rsi
    movl %eax, (%rdi,%rsi,4)
    incl %edx
    jmp .LdieSimulators3
.LdieSimulators3d:
    incl %ebx
    jmp .LdieSimulatorf1
.LdieSimulatorf1d:
    # cur = nxt
    leaq ds_nxt(%rip), %rsi
    leaq ds_cur(%rip), %rdi
    movl $96, %ecx
.LdieSimulatorcp:
    testl %ecx, %ecx
    jz .LdieSimulatorcpd
    movl (%rsi), %eax
    movl %eax, (%rdi)
    addq $4, %rsi
    addq $4, %rdi
    decl %ecx
    jmp .LdieSimulatorcp
.LdieSimulatorcpd:
    incl %r13d
    jmp .LdieSimulatorl
.LdieSimulatordone:
    leaq ds_cur(%rip), %rdi
    xorq %r15, %r15
    xorl %ecx, %ecx
.LdieSimulators4:
    cmpl $96, %ecx
    jge .LdieSimulators4d
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %eax
    addq %rax, %r15
    incl %ecx
    jmp .LdieSimulators4
.LdieSimulators4d:
    movq %r15, %rax
    xorl %edx, %edx
    divq %r12
    movq %rdx, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

