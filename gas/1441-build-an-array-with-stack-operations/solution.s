# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1441. Build an Array With Stack Operations
    # char **buildArray(int *target, int targetSize, int n, int *returnSize)
    # 从 1 扫到 target 末尾：命中目标就 Push，否则 Push 再 Pop。
    #
    # System V AMD64 ABI: rdi = target, esi = targetSize, edx = n, rcx = returnSize
    .section .rodata
op_push:
    .ascii "Push"
    .byte 0
op_pop:
    .ascii "Pop"
    .byte 0
    .bss
    .balign 8
ba_out:
    .zero 2005 * 8
    .text
    .globl buildArray
buildArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # target
    movl %esi, %r13d  # targetSize
    movq %rcx, %r14  # returnSize
    leaq ba_out(%rip), %rbx
    movl $1, %ebp  # 流中的下一个数
    xorl %r15d, %r15d  # 目标下标
    xorl %r8d, %r8d  # 操作个数
.LbuildArrayloop:
    cmpl %r13d, %r15d
    jge .LbuildArraydone
    movslq %r15d, %rax
    movl (%r12,%rax,4), %r9d  # 期望值
    leaq op_push(%rip), %r11
    movslq %r8d, %rax
    movq %r11, (%rbx,%rax,8)
    incl %r8d
    cmpl %r9d, %ebp
    jle .LbuildArraycheck
    jmp .LbuildArraynext
.LbuildArraycheck:
    cmpl %r9d, %ebp
    jne .LbuildArraypop
    incl %r15d
    jmp .LbuildArraynext
.LbuildArraypop:
    leaq op_pop(%rip), %r11
    movslq %r8d, %rax
    movq %r11, (%rbx,%rax,8)
    incl %r8d
.LbuildArraynext:
    incl %ebp
    jmp .LbuildArrayloop
.LbuildArraydone:
    movl %r8d, (%r14)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

