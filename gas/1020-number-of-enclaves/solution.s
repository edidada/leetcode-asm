# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1020. Number of Enclaves
    # int numEnclaves(int** grid, int gridSize, int* gridColSize)
    #
    # 从边界上的陆地出发做 BFS，把能走到边界的地全部标成 2，剩下的 1 就是飞地。
    .section .rodata
drv:
    .byte -1, 1, 0, 0
dcv:
    .byte 0, 0, -1, 1
    .bss
    .balign 4
qr:
    .zero 260000 * 4
qc:
    .zero 260000 * 4
    .text
    .globl numEnclaves
numEnclaves:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %eax
    movl %eax, %r13d
    xorl %r14d, %r14d
    xorl %r15d, %r15d
    movl $0, (%rsp)
    # 左右两列
    xorl %r8d, %r8d
.LnumEnclavesec:
    cmpl %r12d, %r8d
    jge .LnumEnclavesecd
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %r9d, %r9d
.LnumEnclavesec2:
    cmpl $2, %r9d
    jge .LnumEnclavesec2d
    testl %r9d, %r9d
    jz .LnumEnclavesecp0
    movl %r13d, %r10d
    decl %r10d
    jmp .LnumEnclavesecp1
.LnumEnclavesecp0:
    xorl %r10d, %r10d
.LnumEnclavesecp1:
    movslq %r10d, %rax
    cmpl $1, (%rsi,%rax,4)
    jne .LnumEnclavesecn
    movl $2, (%rsi,%rax,4)
    movslq %r15d, %rax
    leaq qr(%rip), %rcx
    movl %r8d, (%rcx,%rax,4)
    leaq qc(%rip), %rcx
    movl %r10d, (%rcx,%rax,4)
    incl %r15d
.LnumEnclavesecn:
    incl %r9d
    jmp .LnumEnclavesec2
.LnumEnclavesec2d:
    incl %r8d
    jmp .LnumEnclavesec
.LnumEnclavesecd:
    # 上下两行
    xorl %r8d, %r8d
.LnumEnclaveser:
    cmpl $2, %r8d
    jge .LnumEnclaveserd
    testl %r8d, %r8d
    jz .LnumEnclaveserp0
    movl %r12d, %r9d
    decl %r9d
    jmp .LnumEnclaveserp1
.LnumEnclaveserp0:
    xorl %r9d, %r9d
.LnumEnclaveserp1:
    movslq %r9d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %r10d, %r10d
.LnumEnclaveser2:
    cmpl %r13d, %r10d
    jge .LnumEnclavesern
    movslq %r10d, %rax
    cmpl $1, (%rsi,%rax,4)
    jne .LnumEnclaveser2n
    movl $2, (%rsi,%rax,4)
    movslq %r15d, %rax
    leaq qr(%rip), %rcx
    movl %r9d, (%rcx,%rax,4)
    leaq qc(%rip), %rcx
    movl %r10d, (%rcx,%rax,4)
    incl %r15d
.LnumEnclaveser2n:
    incl %r10d
    jmp .LnumEnclaveser2
.LnumEnclavesern:
    incl %r8d
    jmp .LnumEnclaveser
.LnumEnclaveserd:
.LnumEnclavesbl:
    cmpl %r15d, %r14d
    jge .LnumEnclavesbld
    movslq %r14d, %rax
    leaq qr(%rip), %rcx
    movl (%rcx,%rax,4), %r8d
    leaq qc(%rip), %rcx
    movl (%rcx,%rax,4), %r9d
    incl %r14d
    movl $0, 4(%rsp)
.LnumEnclavesdr:
    movl 4(%rsp), %ecx
    cmpl $4, %ecx
    jge .LnumEnclavesbl
    movslq %ecx, %rax
    leaq drv(%rip), %rdi
    movsbl (%rdi,%rax,1), %edx
    addl %r8d, %edx
    leaq dcv(%rip), %rdi
    movsbl (%rdi,%rax,1), %esi
    addl %r9d, %esi
    testl %edx, %edx
    js .LnumEnclavesdn2
    cmpl %r12d, %edx
    jge .LnumEnclavesdn2
    testl %esi, %esi
    js .LnumEnclavesdn2
    cmpl %r13d, %esi
    jge .LnumEnclavesdn2
    movslq %edx, %rax
    movq (%rbx,%rax,8), %rdi
    movslq %esi, %rax
    cmpl $1, (%rdi,%rax,4)
    jne .LnumEnclavesdn2
    movl $2, (%rdi,%rax,4)
    movslq %r15d, %rax
    leaq qr(%rip), %rdi
    movl %edx, (%rdi,%rax,4)
    leaq qc(%rip), %rdi
    movl %esi, (%rdi,%rax,4)
    incl %r15d
.LnumEnclavesdn2:
    incl 4(%rsp)
    jmp .LnumEnclavesdr
.LnumEnclavesbld:
    xorl %r8d, %r8d
.LnumEnclavesct:
    cmpl %r12d, %r8d
    jge .LnumEnclavesctd
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %r9d, %r9d
.LnumEnclavesct2:
    cmpl %r13d, %r9d
    jge .LnumEnclavesctn
    movslq %r9d, %rax
    cmpl $1, (%rsi,%rax,4)
    jne .LnumEnclavesct2n
    incl (%rsp)
.LnumEnclavesct2n:
    incl %r9d
    jmp .LnumEnclavesct2
.LnumEnclavesctn:
    incl %r8d
    jmp .LnumEnclavesct
.LnumEnclavesctd:
    movl (%rsp), %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

