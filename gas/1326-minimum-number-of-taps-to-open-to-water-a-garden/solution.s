# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1326. Minimum Number of Taps to Open to Water a Garden
    # int minTaps(int n, int* ranges, int rangesSize)
    #
    # 区间覆盖 [0, n]：每次在「左端点已被覆盖」的区间中选择右端点最远的那个。
    .text
    .globl minTaps
minTaps:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movq %rsi, %rbx
    movl %edx, %r13d  # 个数
    xorl %r14d, %r14d  # 已覆盖到的位置
    xorl %r15d, %r15d  # 使用的水龙头数
.LminTapslp:
    cmpl %r12d, %r14d
    jge .LminTapsdone
    movl %r14d, %r8d  # 本轮最远覆盖
    xorl %ecx, %ecx
.LminTapssc:
    cmpl %r13d, %ecx
    jge .LminTapschk
    movl (%rbx,%rcx,4), %eax
    movl %ecx, %edx
    subl %eax, %edx  # 左端点
    cmpl %r14d, %edx
    jg .LminTapsnx
    movl %ecx, %edx
    addl %eax, %edx  # 右端点
    cmpl %r8d, %edx
    jle .LminTapsnx
    movl %edx, %r8d
.LminTapsnx:
    incl %ecx
    jmp .LminTapssc
.LminTapschk:
    cmpl %r14d, %r8d
    jle .LminTapsfail
    movl %r8d, %r14d
    incl %r15d
    jmp .LminTapslp
.LminTapsdone:
    movl %r15d, %eax
    jmp .LminTapsout
.LminTapsfail:
    movl $-1, %eax
.LminTapsout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

