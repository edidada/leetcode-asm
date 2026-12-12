# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1559. Detect Cycles in 2D Grid
    # bool containsCycle(char** grid, int gridSize, int* gridColSize)
    #
    # 把同字符的相邻格子用并查集连起来：若两个格子已经连通又要合并，说明存在环。
    .bss
par59:
    .zero 250005 * 4
    .text
    # edi = x -> eax = root
find59:
    leaq par59(%rip), %r8
    movl %edi, %eax
.Lfind59l:
    movslq %eax, %rdx
    movl (%r8,%rdx,4), %ecx
    cmpl %eax, %ecx
    je .Lfind59d
    movl %ecx, %eax
    jmp .Lfind59l
.Lfind59d:
    ret
    # edi = a, esi = b -> eax = 1 表示成环
union59:
    pushq %rbx
    pushq %r12
    movl %esi, %r12d
    call find59
    movl %eax, %ebx
    movl %r12d, %edi
    call find59
    cmpl %ebx, %eax
    je .Lunion59cyc
    leaq par59(%rip), %r8
    movslq %eax, %rdx
    movl %ebx, (%r8,%rdx,4)
    xorl %eax, %eax
    jmp .Lunion59r
.Lunion59cyc:
    movl $1, %eax
.Lunion59r:
    popq %r12
    popq %rbx
    ret
    .globl containsCycle
containsCycle:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rsp, %rbp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d  # 列数
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, %r14d  # 总格子数
    leaq par59(%rip), %r8
    xorl %ecx, %ecx
.LcontainsCyclez:
    cmpl %r14d, %ecx
    jge .LcontainsCyclezd
    movslq %ecx, %rax
    movl %ecx, (%r8,%rax,4)
    incl %ecx
    jmp .LcontainsCyclez
.LcontainsCyclezd:
    xorl %r15d, %r15d  # r
.LcontainsCyclerow:
    cmpl %r12d, %r15d
    jge .LcontainsCycleno
    movslq %r15d, %rax
    movq (%rbx,%rax,8), %rax
    movq %rax, (%rbp)  # 当前行
    movl $0, 12(%rbp)  # c
.LcontainsCyclecol:
    movl 12(%rbp), %eax
    cmpl %r13d, %eax
    jge .LcontainsCyclecold
    movq (%rbp), %r9
    movslq %eax, %rdx
    movzbl (%r9,%rdx,1), %ecx
    movl %ecx, 16(%rbp)  # 颜色
    movl %r15d, %edx
    imull %r13d, %edx
    addl %eax, %edx
    movl %edx, 8(%rbp)  # idx
    # 右邻
    movl %eax, %edx
    incl %edx
    cmpl %r13d, %edx
    jge .LcontainsCyclenor
    movq (%rbp), %r9
    movslq %edx, %rdx
    movzbl (%r9,%rdx,1), %ecx
    cmpl 16(%rbp), %ecx
    jne .LcontainsCyclenor
    movl 8(%rbp), %edi
    movl %edi, %esi
    incl %esi
    call union59
    testl %eax, %eax
    jnz .LcontainsCycleyes
.LcontainsCyclenor:
    # 下邻
    movl %r15d, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LcontainsCyclenod
    cdqe 
    movq (%rbx,%rax,8), %r9
    movl 12(%rbp), %ecx
    movslq %ecx, %rdx
    movzbl (%r9,%rdx,1), %ecx
    cmpl 16(%rbp), %ecx
    jne .LcontainsCyclenod
    movl 8(%rbp), %edi
    movl %edi, %esi
    addl %r13d, %esi
    call union59
    testl %eax, %eax
    jnz .LcontainsCycleyes
.LcontainsCyclenod:
    incl 12(%rbp)
    jmp .LcontainsCyclecol
.LcontainsCyclecold:
    incl %r15d
    jmp .LcontainsCyclerow
.LcontainsCycleyes:
    movl $1, %eax
    jmp .LcontainsCycleret
.LcontainsCycleno:
    xorl %eax, %eax
.LcontainsCycleret:
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

