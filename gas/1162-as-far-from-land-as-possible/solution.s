# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1162. As Far From Land as Possible
    # int maxDistance(int** grid, int gridSize, int* gridColSize)
    #
    # 多源 BFS：所有陆地入队，dist 初始 0，逐层扩散到水域，
    # 水域里最大的 dist 就是答案。
    .bss
    .balign 4
afd_dist:
    .zero 10000 * 4
afd_q:
    .zero 10000 * 4
    .text
    .globl maxDistance
maxDistance:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq afd_dist(%rip), %r13
    leaq afd_q(%rip), %r14
    movl $10000, %ecx
    movl $-1, %eax
    leaq afd_dist(%rip), %rdi
    rep stosl
    xorl %r15d, %r15d
    xorl %ebp, %ebp
.LmaxDistanceiloop:
    cmpl %r12d, %ebp
    jge .LmaxDistanceid
    xorl %r8d, %r8d
.LmaxDistancejloop:
    cmpl %r12d, %r8d
    jge .LmaxDistancejd
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rdx
    movslq %r8d, %rcx
    movl (%rdx,%rcx,4), %eax
    cmpl $1, %eax
    jne .LmaxDistancejn
    movl %ebp, %eax
    imull %r12d, %eax
    addl %r8d, %eax
    movslq %eax, %rdx
    movl $0, (%r13,%rdx,4)
    movslq %r15d, %rdx
    movl %eax, (%r14,%rdx,4)
    incl %r15d
.LmaxDistancejn:
    incl %r8d
    jmp .LmaxDistancejloop
.LmaxDistancejd:
    incl %ebp
    jmp .LmaxDistanceiloop
.LmaxDistanceid:
    xorl %ebp, %ebp
    xorl %r9d, %r9d
.LmaxDistancebfs:
    cmpl %r15d, %ebp
    jge .LmaxDistancebfsd
    movslq %ebp, %rax
    movl (%r14,%rax,4), %eax
    movl %eax, %ecx
    xorl %edx, %edx
    divl %r12d
    movl %eax, %r10d
    movl %edx, %r11d
    movslq %ecx, %rax
    movl (%r13,%rax,4), %r8d
    # 上
    testl %r10d, %r10d
    jz .LmaxDistanced1
    movl %ecx, %eax
    subl %r12d, %eax
    movslq %eax, %rax
    cmpl $-1, (%r13,%rax,4)
    jne .LmaxDistanced1
    leal 1(%r8d), %edx
    movl %edx, (%r13,%rax,4)
    movslq %r15d, %rax
    movl %ecx, %edx
    subl %r12d, %edx
    movl %edx, (%r14,%rax,4)
    incl %r15d
.LmaxDistanced1:
    # 下
    movl %r10d, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LmaxDistanced2
    movl %ecx, %eax
    addl %r12d, %eax
    movslq %eax, %rax
    cmpl $-1, (%r13,%rax,4)
    jne .LmaxDistanced2
    leal 1(%r8d), %edx
    movl %edx, (%r13,%rax,4)
    movslq %r15d, %rax
    movl %ecx, %edx
    addl %r12d, %edx
    movl %edx, (%r14,%rax,4)
    incl %r15d
.LmaxDistanced2:
    # 左
    testl %r11d, %r11d
    jz .LmaxDistanced3
    movl %ecx, %eax
    decl %eax
    movslq %eax, %rax
    cmpl $-1, (%r13,%rax,4)
    jne .LmaxDistanced3
    leal 1(%r8d), %edx
    movl %edx, (%r13,%rax,4)
    movslq %r15d, %rax
    movl %ecx, %edx
    decl %edx
    movl %edx, (%r14,%rax,4)
    incl %r15d
.LmaxDistanced3:
    # 右
    movl %r11d, %eax
    incl %eax
    cmpl %r12d, %eax
    jge .LmaxDistanced4
    movl %ecx, %eax
    incl %eax
    movslq %eax, %rax
    cmpl $-1, (%r13,%rax,4)
    jne .LmaxDistanced4
    leal 1(%r8d), %edx
    movl %edx, (%r13,%rax,4)
    movslq %r15d, %rax
    movl %ecx, %edx
    incl %edx
    movl %edx, (%r14,%rax,4)
    incl %r15d
.LmaxDistanced4:
    movslq %ecx, %rax
    movl (%r13,%rax,4), %eax
    cmpl %r9d, %eax
    jle .LmaxDistancepc
    movl %eax, %r9d
.LmaxDistancepc:
    incl %ebp
    jmp .LmaxDistancebfs
.LmaxDistancebfsd:
    cmpl $0, %r9d
    jne .LmaxDistanceret
    movl $-1, %r9d
.LmaxDistanceret:
    movl %r9d, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

