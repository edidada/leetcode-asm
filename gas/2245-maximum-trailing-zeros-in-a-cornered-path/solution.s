# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2245. Maximum Trailing Zeros in a Cornered Path
    # int maxTrailingZeros(int** grid, int gridSize, int* gridColSize)
    #
    # 尾零数 = min(路径上 2 的因子总数, 5 的因子总数)。
    # 先做行前缀 R2/R5 与列前缀 C2/C5，再对每个格子枚举四种拐角组合：
    # 竖段（含本格）+ 横段（不含本格），取 min 的最大值。
    .bss
R2:
    .zero 1002001 * 4
R5:
    .zero 1002001 * 4
C2:
    .zero 1002001 * 4
C5:
    .zero 1002001 * 4
u2:
    .zero 1 * 4
u5:
    .zero 1 * 4
d2v:
    .zero 1 * 4
d5v:
    .zero 1 * 4
l2:
    .zero 1 * 4
l5:
    .zero 1 * 4
r2v:
    .zero 1 * 4
r5v:
    .zero 1 * 4
best45:
    .zero 1 * 4
    .text
    .globl maxTrailingZeros
maxTrailingZeros:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # m
    movl (%rdx), %r13d  # n
    # ---------- 行前缀 ----------
    xorl %r14d, %r14d
.LmaxTrailingZerosi:
    cmpl %r12d, %r14d
    jge .LmaxTrailingZerosidone
    movslq %r14d, %rax
    movq (%rbx,%rax,8), %r15
    movl %r14d, %eax
    movl %r13d, %edx
    incl %edx
    imull %edx, %eax
    movslq %eax, %r11  # rbase
    leaq R2(%rip), %r8
    leaq R5(%rip), %r9
    movl $0, (%r8,%r11,4)
    movl $0, (%r9,%r11,4)
    xorl %ecx, %ecx
.LmaxTrailingZerosj:
    cmpl %r13d, %ecx
    jge .LmaxTrailingZerosjd
    movslq %ecx, %rax
    movl (%r15,%rax,4), %ebp
    # c2
    xorl %edi, %edi
    movl %ebp, %eax
.LmaxTrailingZerosq2:
    testl $1, %eax
    jnz .LmaxTrailingZerosq2d
    shrl $1, %eax
    incl %edi
    jmp .LmaxTrailingZerosq2
.LmaxTrailingZerosq2d:
    # c5
    xorl %esi, %esi
    movl %ebp, %eax
.LmaxTrailingZerosq5:
    xorl %edx, %edx
    movl $5, %ebp
    divl %ebp
    testl %edx, %edx
    jnz .LmaxTrailingZerosq5d
    incl %esi
    jmp .LmaxTrailingZerosq5
.LmaxTrailingZerosq5d:
    leaq (%r11,%rcx,1), %rax
    movslq %eax, %rax
    movl (%r8,%rax,4), %edx
    addl %edi, %edx
    leaq 1(%r11,%rcx,1), %rax
    movslq %eax, %rax
    movl %edx, (%r8,%rax,4)
    leaq (%r11,%rcx,1), %rax
    movslq %eax, %rax
    movl (%r9,%rax,4), %edx
    addl %esi, %edx
    leaq 1(%r11,%rcx,1), %rax
    movslq %eax, %rax
    movl %edx, (%r9,%rax,4)
    incl %ecx
    jmp .LmaxTrailingZerosj
.LmaxTrailingZerosjd:
    incl %r14d
    jmp .LmaxTrailingZerosi
.LmaxTrailingZerosidone:
    # ---------- 列前缀 ----------
    xorl %ecx, %ecx  # j
.LmaxTrailingZerosjc:
    cmpl %r13d, %ecx
    jge .LmaxTrailingZerosjcd
    leaq C2(%rip), %r8
    leaq C5(%rip), %r9
    movslq %ecx, %rax
    movl $0, (%r8,%rax,4)
    movl $0, (%r9,%rax,4)
    xorl %r14d, %r14d
.LmaxTrailingZerosic:
    cmpl %r12d, %r14d
    jge .LmaxTrailingZerosicd
    # c2 = R2[i][j+1]-R2[i][j]
    movl %r14d, %eax
    movl %r13d, %edx
    incl %edx
    imull %edx, %eax
    addl %ecx, %eax
    movslq %eax, %r11
    leaq R2(%rip), %r8
    movl 4(%r8,%r11,4), %edi
    subl (%r8,%r11,4), %edi
    leaq R5(%rip), %r8
    movl 4(%r8,%r11,4), %esi
    subl (%r8,%r11,4), %esi
    # C[i+1][j] = C[i][j] + c
    movl %r14d, %eax
    incl %eax
    imull %r13d, %eax
    addl %ecx, %eax
    movslq %eax, %r10
    movl %r10d, %eax
    subl %r13d, %eax
    movslq %eax, %rax
    leaq C2(%rip), %r8
    movl (%r8,%rax,4), %edx
    addl %edi, %edx
    movl %edx, (%r8,%r10,4)
    leaq C5(%rip), %r8
    movl (%r8,%rax,4), %edx
    addl %esi, %edx
    movl %edx, (%r8,%r10,4)
    incl %r14d
    jmp .LmaxTrailingZerosic
.LmaxTrailingZerosicd:
    incl %ecx
    jmp .LmaxTrailingZerosjc
.LmaxTrailingZerosjcd:
    # ---------- 枚举 ----------
    movl $0, best45(%rip)
    xorl %r14d, %r14d
.LmaxTrailingZerosei:
    cmpl %r12d, %r14d
    jge .LmaxTrailingZerosdone
    xorl %r15d, %r15d
.LmaxTrailingZerosej:
    cmpl %r13d, %r15d
    jge .LmaxTrailingZerosejd
    # rbase = i*(n+1), cbase = i*n + j, cbase1 = (i+1)*n + j
    movl %r14d, %eax
    movl %r13d, %edx
    incl %edx
    imull %edx, %eax
    movslq %eax, %rbp  # rbase
    movl %r14d, %eax
    imull %r13d, %eax
    addl %r15d, %eax
    movslq %eax, %r10  # cbase
    movl %r10d, %eax
    addl %r13d, %eax
    movslq %eax, %r11  # cbase + n
    # up（含本格）= C2[cbase1]
    leaq C2(%rip), %r8
    movl (%r8,%r11,4), %eax
    movl %eax, u2(%rip)
    leaq C5(%rip), %r8
    movl (%r8,%r11,4), %eax
    movl %eax, u5(%rip)
    # 列总 = C2[(m-1)*n + j + n] = C2[m*n + j]
    movl %r12d, %eax
    imull %r13d, %eax
    addl %r15d, %eax
    movslq %eax, %r9
    leaq C2(%rip), %r8
    movl (%r8,%r9,4), %eax
    subl u2(%rip), %eax
    addl u2(%rip), %eax  # 保持列总
    # down（含本格）= 列总 - C2[cbase]
    leaq C2(%rip), %r8
    movl (%r8,%r9,4), %edx  # 列总 2
    subl (%r8,%r10,4), %edx  # down2
    movl %edx, d2v(%rip)
    leaq C5(%rip), %r8
    movl (%r8,%r9,4), %edx
    subl (%r8,%r10,4), %edx
    movl %edx, d5v(%rip)
    # left（不含本格）= R2[rbase + j]；right = R2[rbase + n] - R2[rbase + j + 1]
    leaq (%rbp,%r15,1), %r9  # ridx = rbase + j
    leaq R2(%rip), %r8
    movl (%r8,%r9,4), %eax
    movl %eax, l2(%rip)
    leaq R5(%rip), %r8
    movl (%r8,%r9,4), %eax
    movl %eax, l5(%rip)
    movl %r13d, %eax
    movslq %eax, %rax
    leaq (%rbp,%rax,1), %rdi  # rbase + n
    leaq R2(%rip), %r8
    movl (%r8,%rdi,4), %edx
    leaq 1(%r9), %rsi
    subl (%r8,%rsi,4), %edx
    movl %edx, r2v(%rip)
    leaq R5(%rip), %r8
    movl (%r8,%rdi,4), %edx
    subl (%r8,%rsi,4), %edx
    movl %edx, r5v(%rip)
    # 四种组合
    movl $0, %ecx  # 0..3
.LmaxTrailingZeroscombo:
    cmpl $4, %ecx
    jge .LmaxTrailingZeroscombod
    # 竖段
    movl u2(%rip), %edx
    movl u5(%rip), %esi
    testl $2, %ecx
    jz .LmaxTrailingZerosvert
    movl d2v(%rip), %edx
    movl d5v(%rip), %esi
.LmaxTrailingZerosvert:
    # 横段
    movl l2(%rip), %edi
    movl l5(%rip), %r8d
    testl $1, %ecx
    jz .LmaxTrailingZeroshorz
    movl r2v(%rip), %edi
    movl r5v(%rip), %r8d
.LmaxTrailingZeroshorz:
    addl %edi, %edx  # t2
    addl %r8d, %esi  # t5
    cmpl %esi, %edx
    jle .LmaxTrailingZerosm
    movl %esi, %eax
    jmp .LmaxTrailingZerosm2
.LmaxTrailingZerosm:
    movl %edx, %eax
.LmaxTrailingZerosm2:
    cmpl best45(%rip), %eax
    jle .LmaxTrailingZeroscnext
    movl %eax, best45(%rip)
.LmaxTrailingZeroscnext:
    incl %ecx
    jmp .LmaxTrailingZeroscombo
.LmaxTrailingZeroscombod:
    incl %r15d
    jmp .LmaxTrailingZerosej
.LmaxTrailingZerosejd:
    incl %r14d
    jmp .LmaxTrailingZerosei
.LmaxTrailingZerosdone:
    movl best45(%rip), %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

