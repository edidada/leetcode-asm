# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1139. Largest 1-Bordered Square
    # int largest1BorderedSquare(int** grid, int gridSize, int* gridColSize)
    #
    # 先做行前缀和 rp 与列前缀和 cp，任意一条横边/竖边上 1 的个数 O(1)。
    # 从最大边长往下枚举，检查四条边是否全为 1，第一个命中的边长平方就是答案。
    .bss
    .balign 4
lbs_rp:
    .zero 10302 * 4
lbs_cp:
    .zero 10302 * 4
    .text
    .globl largest1BorderedSquare
largest1BorderedSquare:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq lbs_rp(%rip), %r13
    leaq lbs_cp(%rip), %r14
    movl %r12d, %r15d
    incl %r15d  # w = n + 1
    movl %r15d, %eax
    imull %r15d, %eax
    movl %eax, %ecx
    xorl %eax, %eax
    movq %r13, %rdi
    rep stosl
    movl %r15d, %eax
    imull %r15d, %eax
    movl %eax, %ecx
    xorl %eax, %eax
    movq %r14, %rdi
    rep stosl
    xorl %ebp, %ebp
.Llargest1BorderedSquarerows:
    cmpl %r12d, %ebp
    jge .Llargest1BorderedSquarerowsd
    xorl %r8d, %r8d
.Llargest1BorderedSquarecols:
    cmpl %r12d, %r8d
    jge .Llargest1BorderedSquarecolsd
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rdx
    movslq %r8d, %rcx
    movl (%rdx,%rcx,4), %r9d
    # rp[i][j+1] = rp[i][j] + v
    movl %ebp, %eax
    imull %r15d, %eax
    addl %r8d, %eax
    movslq %eax, %r10
    movl (%r13,%r10,4), %r11d
    addl %r9d, %r11d
    movl %r11d, 4(%r13,%r10,4)
    # cp[j][i+1] = cp[j][i] + v
    movl %r8d, %eax
    imull %r15d, %eax
    addl %ebp, %eax
    movslq %eax, %r10
    movl (%r14,%r10,4), %r11d
    addl %r9d, %r11d
    movl %r11d, 4(%r14,%r10,4)
    incl %r8d
    jmp .Llargest1BorderedSquarecols
.Llargest1BorderedSquarecolsd:
    incl %ebp
    jmp .Llargest1BorderedSquarerows
.Llargest1BorderedSquarerowsd:
    movl %r15d, (%rsp)  # 保存 w = n + 1
    movl %r12d, %r15d  # 边长 s
.Llargest1BorderedSquaresz:
    testl %r15d, %r15d
    jle .Llargest1BorderedSquarezero
    xorl %ebp, %ebp
.Llargest1BorderedSquarebi:
    movl %ebp, %eax
    addl %r15d, %eax
    cmpl %r12d, %eax
    jg .Llargest1BorderedSquaresznext
    xorl %r8d, %r8d
.Llargest1BorderedSquarebj:
    movl %r8d, %eax
    addl %r15d, %eax
    cmpl %r12d, %eax
    jg .Llargest1BorderedSquarebnext
    # 上边 rp[i][j..j+s]
    movl %ebp, %eax
    imull (%rsp), %eax  # 行首偏移 i*(n+1)
    movl %eax, %r9d
    addl %r8d, %r9d
    movslq %r9d, %r10
    movl (%r13,%r10,4), %ecx
    addq %r15, %r10
    movl (%r13,%r10,4), %eax
    subl %ecx, %eax
    movl %eax, %ecx
    cmpl %r15d, %ecx
    jne .Llargest1BorderedSquarebjne
    # 下边 rp[i+s-1][j..j+s]
    movl %ebp, %eax
    addl %r15d, %eax
    decl %eax
    imull (%rsp), %eax
    addl %r8d, %eax
    movslq %eax, %r10
    movl (%r13,%r10,4), %ecx
    addq %r15, %r10
    movl (%r13,%r10,4), %eax
    subl %ecx, %eax
    movl %eax, %ecx
    cmpl %r15d, %ecx
    jne .Llargest1BorderedSquarebjne
    # 左边 cp[j][i..i+s]
    movl %r8d, %eax
    imull (%rsp), %eax
    addl %ebp, %eax
    movslq %eax, %r10
    movl (%r14,%r10,4), %ecx
    addq %r15, %r10
    movl (%r14,%r10,4), %eax
    subl %ecx, %eax
    movl %eax, %ecx
    cmpl %r15d, %ecx
    jne .Llargest1BorderedSquarebjne
    # 右边 cp[j+s-1][i..i+s]
    movl %r8d, %eax
    addl %r15d, %eax
    decl %eax
    imull (%rsp), %eax
    addl %ebp, %eax
    movslq %eax, %r10
    movl (%r14,%r10,4), %ecx
    addq %r15, %r10
    movl (%r14,%r10,4), %eax
    subl %ecx, %eax
    movl %eax, %ecx
    cmpl %r15d, %ecx
    jne .Llargest1BorderedSquarebjne
    movl %r15d, %eax
    imull %r15d, %eax
    jmp .Llargest1BorderedSquareret
.Llargest1BorderedSquarebjne:
    incl %r8d
    jmp .Llargest1BorderedSquarebj
.Llargest1BorderedSquarebnext:
    incl %ebp
    jmp .Llargest1BorderedSquarebi
.Llargest1BorderedSquaresznext:
    decl %r15d
    jmp .Llargest1BorderedSquaresz
.Llargest1BorderedSquarezero:
    xorl %eax, %eax
.Llargest1BorderedSquareret:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

