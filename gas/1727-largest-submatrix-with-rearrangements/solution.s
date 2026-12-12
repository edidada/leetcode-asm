# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1727. Largest Submatrix With Rearrangements
    # int largestSubmatrix(int** matrix, int matrixSize, int* matrixColSize)
    #
    # 自底向上累计每列连续 1 的高度，逐行排序后取 h*(j+1)。
    .bss
hgt27:
    .zero 100005 * 4
bkt27:
    .zero 100005 * 4
    .text
    .globl largestSubmatrix
largestSubmatrix:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # matrix
    movl %esi, %r12d  # rows
    movl (%rdx), %eax  # cols
    movl %eax, %r13d
    leaq hgt27(%rip), %r14
    xorl %ecx, %ecx
.LlargestSubmatrixz:
    cmpl %r13d, %ecx
    jge .LlargestSubmatrixzd
    movslq %ecx, %rax
    movl $0, (%r14,%rax,4)
    incl %ecx
    jmp .LlargestSubmatrixz
.LlargestSubmatrixzd:
    xorl %r15d, %r15d  # 答案
    movl %r12d, %ecx
    decl %ecx  # 从最后一行开始
.LlargestSubmatrixrow:
    testl %ecx, %ecx
    js .LlargestSubmatrixdone
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx  # 行指针
    xorl %r8d, %r8d  # j
.LlargestSubmatrixupd:
    cmpl %r13d, %r8d
    jge .LlargestSubmatrixupdd
    movslq %r8d, %rax
    movl (%rdx,%rax,4), %eax
    testl %eax, %eax
    jz .LlargestSubmatrixzero
    movslq %r8d, %rax
    incl (%r14,%rax,4)
    jmp .LlargestSubmatrixupn
.LlargestSubmatrixzero:
    movslq %r8d, %rax
    movl $0, (%r14,%rax,4)
.LlargestSubmatrixupn:
    incl %r8d
    jmp .LlargestSubmatrixupd
.LlargestSubmatrixupdd:
    # 计数排序（高度 0..rows）
    leaq bkt27(%rip), %r9
    movl %r12d, %eax
    incl %eax
    xorl %r8d, %r8d
.LlargestSubmatrixcz2:
    cmpl %eax, %r8d
    jge .LlargestSubmatrixcz2d
    movslq %r8d, %rdx
    movl $0, (%r9,%rdx,4)
    incl %r8d
    jmp .LlargestSubmatrixcz2
.LlargestSubmatrixcz2d:
    xorl %r8d, %r8d
.LlargestSubmatrixcnt2:
    cmpl %r13d, %r8d
    jge .LlargestSubmatrixcnt2d
    movslq %r8d, %rax
    movl (%r14,%rax,4), %eax
    cdqe 
    incl (%r9,%rax,4)
    incl %r8d
    jmp .LlargestSubmatrixcnt2
.LlargestSubmatrixcnt2d:
    # 从高到低遍历，累计列数
    movl %r12d, %eax
    movl %eax, %r10d  # 当前高度
    xorl %r11d, %r11d  # 已累计列数
.LlargestSubmatrixscan:
    testl %r10d, %r10d
    js .LlargestSubmatrixscand
    movslq %r10d, %rax
    movl (%r9,%rax,4), %eax
    addl %eax, %r11d
    testl %r11d, %r11d
    jz .LlargestSubmatrixnext_h
    movl %r10d, %eax
    imull %r11d, %eax
    cmpl %r15d, %eax
    jle .LlargestSubmatrixnext_h
    movl %eax, %r15d
.LlargestSubmatrixnext_h:
    decl %r10d
    jmp .LlargestSubmatrixscan
.LlargestSubmatrixscand:
    decl %ecx
    jmp .LlargestSubmatrixrow
.LlargestSubmatrixdone:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

