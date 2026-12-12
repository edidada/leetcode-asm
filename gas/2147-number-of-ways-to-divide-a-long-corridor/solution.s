# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2147. Number of Ways to Divide a Long Corridor
    # int numberOfWays(char* corridor)
    #
    # 每个隔间必须恰好两个座位：座位数为 0 或奇数时无解；
    # 相邻两对的「第二座」与「第一座」之间每个空隙都能放隔板，方案数连乘。
    .bss
seat47:
    .zero 100005 * 4
    .text
    .globl numberOfWays
numberOfWays:
    pushq %rbx
    pushq %r12
    pushq %r13
    xorl %r12d, %r12d  # 座位数
    xorl %ecx, %ecx  # 位置
    leaq seat47(%rip), %rbx
.LnumberOfWaysscan:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LnumberOfWaysscand
    cmpl $83, %eax
    jne .LnumberOfWaysnext
    movslq %r12d, %rdx
    movl %ecx, (%rbx,%rdx,4)
    incl %r12d
.LnumberOfWaysnext:
    incl %ecx
    jmp .LnumberOfWaysscan
.LnumberOfWaysscand:
    testl %r12d, %r12d
    jz .LnumberOfWayszero
    testl $1, %r12d
    jnz .LnumberOfWayszero
    movl %r12d, %r13d
    shrl $1, %r13d  # 对数
    movl $1, %r8d  # ans
    movl $1, %ecx  # i
.LnumberOfWaysmul:
    cmpl %r13d, %ecx
    jge .LnumberOfWaysmdone
    movl %ecx, %eax
    addl %eax, %eax  # 2i
    movslq %eax, %rdx
    movl (%rbx,%rdx,4), %r9d  # seat[2i]
    subl -4(%rbx,%rdx,4), %r9d  # seat[2i-1]
    movslq %r9d, %r9
    movslq %r8d, %r8
    imulq %r9, %r8
    movq %r8, %rax
    xorl %edx, %edx
    movq $1000000007, %r9
    divq %r9
    movl %edx, %r8d
    incl %ecx
    jmp .LnumberOfWaysmul
.LnumberOfWaysmdone:
    movl %r8d, %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
.LnumberOfWayszero:
    xorl %eax, %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

