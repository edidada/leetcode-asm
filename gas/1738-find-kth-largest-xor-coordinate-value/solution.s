# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1738. Find Kth Largest XOR Coordinate Value
    # int kthLargestValue(int** matrix, int matrixSize, int* matrixColSize, int k)
    #
    # 二维前缀异或后，用计数排序从大到小找第 k 个。
    .bss
pre38:
    .zero 100005 * 4
cnt38:
    .zero 1100000 * 4
    .text
    .globl kthLargestValue
kthLargestValue:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # matrix
    movl %esi, %r12d  # rows
    movl (%rdx), %eax  # cols
    movl %eax, %r13d
    movl %ecx, %r14d  # k
    # 二维前缀异或，pre38[(i+1)*(cols+1) + (j+1)]
    movl %r13d, %eax
    incl %eax
    movl %eax, %r15d  # 行跨度 = cols+1
    leaq pre38(%rip), %r8
    # 清零
    movl %r12d, %eax
    incl %eax
    imull %r15d, %eax
    xorl %ecx, %ecx
.LkthLargestValuez:
    cmpl %eax, %ecx
    jge .LkthLargestValuezd
    movslq %ecx, %rdx
    movl $0, (%r8,%rdx,4)
    incl %ecx
    jmp .LkthLargestValuez
.LkthLargestValuezd:
    xorl %ecx, %ecx  # i
.LkthLargestValuerows:
    cmpl %r12d, %ecx
    jge .LkthLargestValuerowsd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx  # 行指针
    xorl %r9d, %r9d  # j
.LkthLargestValuecols:
    cmpl %r13d, %r9d
    jge .LkthLargestValuecolsd
    # pre = 左 ^ 上 ^ 左上 ^ 当前
    movl %ecx, %eax
    incl %eax
    imull %r15d, %eax
    addl %r9d, %eax
    incl %eax  # 当前格子位置 (i+1)*(c+1)+(j+1)
    movl %eax, %r10d  # 保存位置
    # 左
    movslq %eax, %rax
    decq %rax
    movl (%r8,%rax,4), %r11d
    # 上
    movl %r10d, %eax
    subl %r15d, %eax
    cdqe 
    xorl (%r8,%rax,4), %r11d
    # 左上
    movl %r10d, %eax
    subl %r15d, %eax
    decl %eax
    cdqe 
    xorl (%r8,%rax,4), %r11d
    # 当前值
    movslq %r9d, %rax
    xorl (%rdx,%rax,4), %r11d
    movslq %r10d, %rax
    movl %r11d, (%r8,%rax,4)
    incl %r9d
    jmp .LkthLargestValuecols
.LkthLargestValuecolsd:
    incl %ecx
    jmp .LkthLargestValuerows
.LkthLargestValuerowsd:
    # 计数排序
    leaq cnt38(%rip), %r9
    movl $1048576, %ecx
    xorl %eax, %eax
.LkthLargestValuecz:
    decl %ecx
    js .LkthLargestValueczd
    movslq %ecx, %rdx
    movl $0, (%r9,%rdx,4)
    jmp .LkthLargestValuecz
.LkthLargestValueczd:
    xorl %ecx, %ecx  # i
.LkthLargestValuecollect:
    cmpl %r12d, %ecx
    jge .LkthLargestValuecold
    xorl %r10d, %r10d  # j
.LkthLargestValuecin:
    cmpl %r13d, %r10d
    jge .LkthLargestValuecind
    movl %ecx, %eax
    incl %eax
    imull %r15d, %eax
    addl %r10d, %eax
    incl %eax  # (i+1)*(cols+1)+(j+1)
    cdqe 
    movl (%r8,%rax,4), %eax
    cdqe 
    incl (%r9,%rax,4)
    incl %r10d
    jmp .LkthLargestValuecin
.LkthLargestValuecind:
    incl %ecx
    jmp .LkthLargestValuecollect
.LkthLargestValuecold:
    # 从大到小找第 k 个
    movl $1048575, %ecx
    movl %r14d, %r11d
.LkthLargestValueseek:
    testl %ecx, %ecx
    js .LkthLargestValuedone
    movslq %ecx, %rax
    movl (%r9,%rax,4), %eax
    cmpl %r11d, %eax
    jge .LkthLargestValuedone
    subl %eax, %r11d
    decl %ecx
    jmp .LkthLargestValueseek
.LkthLargestValuedone:
    movl %ecx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

