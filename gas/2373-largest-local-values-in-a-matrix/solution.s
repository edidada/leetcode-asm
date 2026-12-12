# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2373. Largest Local Values in a Matrix
    # int **largestLocal(int **grid, int gridSize, int *gridColSize,
    #                    int *returnSize, int **returnColumnSizes)
    # 对每个 3x3 连续子矩阵暴力求最大值，输出 (n-2)x(n-2) 矩阵。
    #
    # System V AMD64 ABI: rdi = grid, esi = n, rdx = colSize, rcx = returnSize,
    #                     r8 = returnColumnSizes
    .equ NMAX, 100
    .bss
    .balign 8
ll_rows:
    .zero 100 * 8
    .balign 4
ll_vals:
    .zero NMAX*NMAX * 4
ll_cols:
    .zero 100 * 4
    .text
    .globl largestLocal
largestLocal:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # n
    movq %rcx, %r14  # returnSize
    movq %r8, %r15  # returnColumnSizes
    movl %r13d, %r10d
    subl $2, %r10d  # m = n - 2
    movl %r10d, (%r14)
    leaq ll_cols(%rip), %rdi
    xorl %ecx, %ecx
.LlargestLocalcset:
    cmpl %r10d, %ecx
    jge .LlargestLocalcend
    movl %r10d, (%rdi,%rcx,4)
    incl %ecx
    jmp .LlargestLocalcset
.LlargestLocalcend:
    leaq ll_rows(%rip), %r8
    leaq ll_vals(%rip), %r9
    xorl %ebx, %ebx  # i
.LlargestLocali:
    cmpl %r10d, %ebx
    jge .LlargestLocaldone
    movl %ebx, %eax
    imull %r10d, %eax
    movslq %eax, %rax
    leaq (%r9,%rax,4), %rdx  # 输出第 i 行
    movslq %ebx, %rax
    movq %rdx, (%r8,%rax,8)
    xorl %ebp, %ebp  # j
.LlargestLocalj:
    cmpl %r10d, %ebp
    jge .LlargestLocalinext
    xorl %r11d, %r11d  # 当前 3x3 最大值
    xorl %ecx, %ecx  # di
.LlargestLocaldi:
    cmpl $3, %ecx
    jge .LlargestLocaljend
    movl %ebx, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movq (%r12,%rax,8), %rdi  # 输入第 i+di 行
    xorl %esi, %esi  # dj
.LlargestLocaldj:
    cmpl $3, %esi
    jge .LlargestLocaldinext
    movl %ebp, %eax
    addl %esi, %eax
    movslq %eax, %rax
    movl (%rdi,%rax,4), %eax
    cmpl %r11d, %eax
    jle .LlargestLocaldjnext
    movl %eax, %r11d
.LlargestLocaldjnext:
    incl %esi
    jmp .LlargestLocaldj
.LlargestLocaldinext:
    incl %ecx
    jmp .LlargestLocaldi
.LlargestLocaljend:
    movl %ebp, %eax  # 行基址已含 i*m，这里只需列偏移
    movl %r11d, (%rdx,%rax,4)
    incl %ebp
    jmp .LlargestLocalj
.LlargestLocalinext:
    incl %ebx
    jmp .LlargestLocali
.LlargestLocaldone:
    leaq ll_cols(%rip), %rax
    movq %rax, (%r15)
    leaq ll_rows(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

