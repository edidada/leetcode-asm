# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1710. Maximum Units on a Truck
    # int maximumUnits(int **boxTypes, int boxTypesSize, int *boxTypesColSize, int truckSize)
    # 按每箱单元数降序排序，再贪心装车。
    #
    # System V AMD64 ABI: rdi = boxTypes, esi = n, rdx = colSize, ecx = truckSize
    .equ BMAX, 1024
    .bss
    .balign 8
bt_rows:
    .zero 1024 * 8
    .text
    .globl maximumUnits
maximumUnits:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # boxTypes
    movl %esi, %r13d  # n
    movl %ecx, %r14d  # truckSize
    leaq bt_rows(%rip), %rbx
    xorl %ecx, %ecx
.LmaximumUnitscopy:
    cmpl %r13d, %ecx
    jge .LmaximumUnitssortinit
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rdx
    movq %rdx, (%rbx,%rax,8)
    incl %ecx
    jmp .LmaximumUnitscopy
.LmaximumUnitssortinit:
    movl $1, %r8d
.LmaximumUnitssout:
    cmpl %r13d, %r8d
    jge .LmaximumUnitsgreedy
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %r9
    movl 4(%r9), %r10d  # units
    movl %r8d, %ecx
.LmaximumUnitsshift:
    testl %ecx, %ecx
    jle .LmaximumUnitsplace
    movslq %ecx, %rax
    movq -8(%rbx,%rax,8), %r11
    movl 4(%r11), %edi
    cmpl %r10d, %edi
    jge .LmaximumUnitsplace
    movq %r11, (%rbx,%rax,8)
    decl %ecx
    jmp .LmaximumUnitsshift
.LmaximumUnitsplace:
    movslq %ecx, %rax
    movq %r9, (%rbx,%rax,8)
    incl %r8d
    jmp .LmaximumUnitssout
.LmaximumUnitsgreedy:
    xorl %eax, %eax  # 总单元数
    xorl %ecx, %ecx  # 索引
    movl %r14d, %r9d  # 剩余容量
.LmaximumUnitsgloop:
    cmpl %r13d, %ecx
    jge .LmaximumUnitsdone
    testl %r9d, %r9d
    jle .LmaximumUnitsdone
    movslq %ecx, %rdx
    movq (%rbx,%rdx,8), %r8
    movl (%r8), %r10d  # 箱数
    movl 4(%r8), %r11d  # 每箱单元数
    cmpl %r9d, %r10d
    jle .LmaximumUnitsall
    movl %r9d, %r10d
.LmaximumUnitsall:
    movl %r10d, %edi
    imull %r11d, %edi
    addl %edi, %eax
    subl %r10d, %r9d
    incl %ecx
    jmp .LmaximumUnitsgloop
.LmaximumUnitsdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

