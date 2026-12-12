# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2500. Delete Greatest Value in Each Row
    # int deleteGreatestValue(int **grid, int gridSize, int *gridColSize)
    # 每行降序排序后，逐列取各行最大值求和。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize
    .text
    .globl deleteGreatestValue
deleteGreatestValue:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # 行数
    movl (%rdx), %r15d  # 列数
    xorl %ebp, %ebp  # i
.LdeleteGreatestValuerowloop:
    cmpl %r13d, %ebp
    jge .LdeleteGreatestValuesuminit
    movslq %ebp, %rax
    movq (%r12,%rax,8), %rbx
    movl $1, %r8d
.LdeleteGreatestValueso:
    cmpl %r15d, %r8d
    jge .LdeleteGreatestValuerownext
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %r9d
    movl %r8d, %ecx
.LdeleteGreatestValuesh:
    testl %ecx, %ecx
    jle .LdeleteGreatestValuesp
    movslq %ecx, %rax
    movl -4(%rbx,%rax,4), %r10d
    cmpl %r9d, %r10d
    jge .LdeleteGreatestValuesp
    movl %r10d, (%rbx,%rax,4)
    decl %ecx
    jmp .LdeleteGreatestValuesh
.LdeleteGreatestValuesp:
    movslq %ecx, %rax
    movl %r9d, (%rbx,%rax,4)
    incl %r8d
    jmp .LdeleteGreatestValueso
.LdeleteGreatestValuerownext:
    incl %ebp
    jmp .LdeleteGreatestValuerowloop
.LdeleteGreatestValuesuminit:
    xorl %eax, %eax  # 总和
    xorl %ecx, %ecx  # 列
.LdeleteGreatestValuejloop:
    cmpl %r15d, %ecx
    jge .LdeleteGreatestValuedone
    movl $2147483648, %r11d  # 该列最大值
    xorl %edx, %edx  # 行
.LdeleteGreatestValueiloop:
    cmpl %r13d, %edx
    jge .LdeleteGreatestValuejend
    movslq %edx, %r8
    movq (%r12,%r8,8), %r9
    movslq %ecx, %r8
    movl (%r9,%r8,4), %r10d
    cmpl %r11d, %r10d
    jle .LdeleteGreatestValueinext
    movl %r10d, %r11d
.LdeleteGreatestValueinext:
    incl %edx
    jmp .LdeleteGreatestValueiloop
.LdeleteGreatestValuejend:
    addl %r11d, %eax
    incl %ecx
    jmp .LdeleteGreatestValuejloop
.LdeleteGreatestValuedone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

