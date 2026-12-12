# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 994. Rotting Oranges
    # int orangesRotting(int** grid, int gridSize, int* gridColSize)
    #
    # 多源 BFS：所有腐烂橘子同时入队，按层推进，每层分钟数加一。
    .section .rodata
drv:
    .byte -1, 1, 0, 0
dcv:
    .byte 0, 0, -1, 1
    .bss
    .balign 4
qr:
    .zero 10000 * 4
qc:
    .zero 10000 * 4
    .text
    .globl orangesRotting
orangesRotting:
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
    xorl %ebp, %ebp
    movl $0, (%rsp)
    xorl %r8d, %r8d
.LorangesRottingir:
    cmpl %r12d, %r8d
    jge .LorangesRottingird
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %r9d, %r9d
.LorangesRottingic:
    cmpl %r13d, %r9d
    jge .LorangesRottingicd
    movslq %r9d, %rax
    movl (%rsi,%rax,4), %edx
    cmpl $1, %edx
    jne .LorangesRottingn1
    incl %ebp
    jmp .LorangesRottingicn
.LorangesRottingn1:
    cmpl $2, %edx
    jne .LorangesRottingicn
    movslq %r15d, %rax
    leaq qr(%rip), %rcx
    movl %r8d, (%rcx,%rax,4)
    leaq qc(%rip), %rcx
    movl %r9d, (%rcx,%rax,4)
    incl %r15d
.LorangesRottingicn:
    incl %r9d
    jmp .LorangesRottingic
.LorangesRottingicd:
    incl %r8d
    jmp .LorangesRottingir
.LorangesRottingird:
    testl %ebp, %ebp
    jnz .LorangesRottingbl
    xorl %eax, %eax
    jmp .LorangesRottingout
.LorangesRottingbl:
    cmpl %r15d, %r14d
    jge .LorangesRottingbad
    movl %r15d, %r10d
.LorangesRottinglv:
    cmpl %r10d, %r14d
    jge .LorangesRottinglvd
    movslq %r14d, %rax
    leaq qr(%rip), %rcx
    movl (%rcx,%rax,4), %r8d
    leaq qc(%rip), %rcx
    movl (%rcx,%rax,4), %r9d
    incl %r14d
    movl $0, 4(%rsp)
.LorangesRottingdr:
    movl 4(%rsp), %ecx
    cmpl $4, %ecx
    jge .LorangesRottinglv
    movslq %ecx, %rax
    leaq drv(%rip), %rdi
    movsbl (%rdi,%rax,1), %edx
    addl %r8d, %edx
    leaq dcv(%rip), %rdi
    movsbl (%rdi,%rax,1), %esi
    addl %r9d, %esi
    testl %edx, %edx
    js .LorangesRottingdn2
    cmpl %r12d, %edx
    jge .LorangesRottingdn2
    testl %esi, %esi
    js .LorangesRottingdn2
    cmpl %r13d, %esi
    jge .LorangesRottingdn2
    movslq %edx, %rax
    movq (%rbx,%rax,8), %rdi
    movslq %esi, %rax
    cmpl $1, (%rdi,%rax,4)
    jne .LorangesRottingdn2
    movl $2, (%rdi,%rax,4)
    movslq %r15d, %rax
    leaq qr(%rip), %rdi
    movl %edx, (%rdi,%rax,4)
    leaq qc(%rip), %rdi
    movl %esi, (%rdi,%rax,4)
    incl %r15d
    decl %ebp
.LorangesRottingdn2:
    incl 4(%rsp)
    jmp .LorangesRottingdr
.LorangesRottinglvd:
    incl (%rsp)
    testl %ebp, %ebp
    jz .LorangesRottingok
    jmp .LorangesRottingbl
.LorangesRottingbad:
    movl $-1, %eax
    jmp .LorangesRottingout
.LorangesRottingok:
    movl (%rsp), %eax
.LorangesRottingout:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

