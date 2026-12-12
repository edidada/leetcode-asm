# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1914. Cyclically Rotating a Grid
    # int** rotateGrid(int** grid, int gridSize, int* gridColSize, int k,
    #                  int* returnSize, int** returnColumnSizes)
    #
    # 逐层把环上的元素摊平到一维缓冲，整体右移 k 位（等效顺时针旋转），再写回。
    .bss
pool14:
    .zero 4096 * 4
rowp14:
    .zero 64 * 8
cols14:
    .zero 64 * 4
bufA14:
    .zero 512 * 4
bufB14:
    .zero 512 * 4
curq14:
    .zero 1 * 8
m14:
    .zero 1 * 4
n14:
    .zero 1 * 4
k14:
    .zero 1 * 4
l14:
    .zero 1 * 4
lay14:
    .zero 1 * 4
mode14:
    .zero 1 * 4
idx14:
    .zero 1 * 4
    .text
    # 单元格读写：eax = 行优先下标；mode14=0 读入 buf，=1 写回网格
put14:
    movslq %eax, %rax
    cmpl $0, mode14(%rip)
    jne .Lput14wr
    movl (%r14,%rax,4), %edx
    movq curq14(%rip), %rcx
    movslq %r15d, %r9
    movl %edx, (%rcx,%r9,4)
    incl %r15d
    ret
.Lput14wr:
    movq curq14(%rip), %rcx
    movslq %r15d, %r9
    movl (%rcx,%r9,4), %edx
    movl %edx, (%r14,%rax,4)
    incl %r15d
    ret
    # 走完当前层的一圈（上→右→下→左）
walk14:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    leaq pool14(%rip), %r14
    movl n14(%rip), %r13d
    movl l14(%rip), %ebx
    movl idx14(%rip), %r15d
    movl m14(%rip), %r12d
    decl %r12d
    subl %ebx, %r12d  # bottom
    movl %r13d, %r11d
    decl %r11d
    subl %ebx, %r11d  # right
    # 上边
    movl %ebx, %r8d
.Lwalk14s1:
    cmpl %r11d, %r8d
    jg .Lwalk14s1d
    movl %ebx, %eax
    imull %r13d, %eax
    addl %r8d, %eax
    call put14
    incl %r8d
    jmp .Lwalk14s1
.Lwalk14s1d:
    # 右边
    movl %ebx, %r8d
    incl %r8d
.Lwalk14s2:
    cmpl %r12d, %r8d
    jg .Lwalk14s2d
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r11d, %eax
    call put14
    incl %r8d
    jmp .Lwalk14s2
.Lwalk14s2d:
    # 下边
    movl %r11d, %r8d
    decl %r8d
.Lwalk14s3:
    cmpl %ebx, %r8d
    jl .Lwalk14s3d
    movl %r12d, %eax
    imull %r13d, %eax
    addl %r8d, %eax
    call put14
    decl %r8d
    jmp .Lwalk14s3
.Lwalk14s3d:
    # 左边
    movl %r12d, %r8d
    decl %r8d
.Lwalk14s4:
    leal 1(%ebx), %eax
    cmpl %eax, %r8d
    jl .Lwalk14s4d
    movl %r8d, %eax
    imull %r13d, %eax
    addl %ebx, %eax
    call put14
    decl %r8d
    jmp .Lwalk14s4
.Lwalk14s4d:
    movl %r15d, idx14(%rip)
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl rotateGrid
rotateGrid:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # m
    movl (%rdx), %r13d  # n
    movl %ecx, %r14d  # k
    movq %r8, %r15  # returnSize
    movq %r9, %rbp  # returnColumnSizes
    movl %r12d, m14(%rip)
    movl %r13d, n14(%rip)
    movl %r14d, k14(%rip)
    # 复制到 pool 并设置行指针
    leaq rowp14(%rip), %rsi
    xorl %r8d, %r8d
.LrotateGridcp:
    cmpl %r12d, %r8d
    jge .LrotateGridcpd
    movslq %r8d, %r9
    movq (%rbx,%r9,8), %r10
    movl %r8d, %eax
    imull %r13d, %eax
    movslq %eax, %rax
    leaq pool14(%rip), %r11
    leaq (%r11,%rax,4), %r11
    movq %r11, (%rsi,%r9,8)
    xorl %ecx, %ecx
.LrotateGridcpr:
    cmpl %r13d, %ecx
    jge .LrotateGridcprd
    movslq %ecx, %rdx
    movl (%r10,%rdx,4), %eax
    movl %eax, (%r11,%rdx,4)
    incl %ecx
    jmp .LrotateGridcpr
.LrotateGridcprd:
    incl %r8d
    jmp .LrotateGridcp
.LrotateGridcpd:
    # 层数
    movl %r12d, %r8d
    cmpl %r8d, %r13d
    cmovll %r13d, %r8d
    shrl $1, %r8d
    movl %r8d, lay14(%rip)
    movl $0, l14(%rip)
.LrotateGridly:
    movl lay14(%rip), %eax
    movl l14(%rip), %ecx
    cmpl %eax, %ecx
    jge .LrotateGridlyd
    # 摊平
    movl $0, mode14(%rip)
    movl $0, idx14(%rip)
    leaq bufA14(%rip), %rax
    movq %rax, curq14(%rip)
    call walk14
    # 旋转 bufA -> bufB
    movl idx14(%rip), %r9d
    testl %r9d, %r9d
    jz .LrotateGridly
    movl k14(%rip), %eax
    xorl %edx, %edx
    divl %r9d
    movl %edx, %r10d  # kk = k % L
    leaq bufA14(%rip), %r11
    leaq bufB14(%rip), %rdi
    xorl %r8d, %r8d
.LrotateGridrot:
    cmpl %r9d, %r8d
    jge .LrotateGridrotd
    movl %r8d, %eax
    addl %r10d, %eax
    xorl %edx, %edx
    divl %r9d
    movslq %r8d, %rax
    movl (%r11,%rax,4), %ecx
    movslq %edx, %rdx
    movl %ecx, (%rdi,%rdx,4)
    incl %r8d
    jmp .LrotateGridrot
.LrotateGridrotd:
    # 写回
    movl $1, mode14(%rip)
    movl $0, idx14(%rip)
    leaq bufB14(%rip), %rax
    movq %rax, curq14(%rip)
    call walk14
    incl l14(%rip)
    jmp .LrotateGridly
.LrotateGridlyd:
    # 输出信息
    movl %r12d, (%r15)
    leaq cols14(%rip), %rcx
    xorl %edx, %edx
.LrotateGridcl:
    cmpl %r12d, %edx
    jge .LrotateGridcld
    movslq %edx, %rax
    movl %r13d, (%rcx,%rax,4)
    incl %edx
    jmp .LrotateGridcl
.LrotateGridcld:
    movq %rcx, (%rbp)
    leaq rowp14(%rip), %rax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

