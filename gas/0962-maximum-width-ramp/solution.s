# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 962. Maximum Width Ramp
    # int maxWidthRamp(int* nums, int numsSize)
    #
    # 从左往右维护严格递减的候选左端点栈，再从右往左扫描并弹栈更新宽度。
    .equ MAXN, 5000
    .bss
    .balign 4
stk:
    .zero 5000 * 4
    .text
    .globl maxWidthRamp
maxWidthRamp:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq stk(%rip), %r13
    movl $0, (%r13)
    xorl %r14d, %r14d  # 栈顶
    movl $1, %ecx
.LmaxWidthRampbuild:
    cmpl %r12d, %ecx
    jge .LmaxWidthRampbuildd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %r14d, %rax
    movl (%r13,%rax,4), %eax
    movslq %eax, %rax
    cmpl (%rbx,%rax,4), %edx
    jge .LmaxWidthRampbn
    incl %r14d
    movslq %r14d, %rax
    movl %ecx, (%r13,%rax,4)
.LmaxWidthRampbn:
    incl %ecx
    jmp .LmaxWidthRampbuild
.LmaxWidthRampbuildd:
    xorl %r15d, %r15d  # 最优
    movl %r12d, %ecx
    decl %ecx
.LmaxWidthRampscan:
    testl %ecx, %ecx
    js .LmaxWidthRampscand
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r8d  # nums[i]
.LmaxWidthRamppop:
    testl %r14d, %r14d
    js .LmaxWidthRamppopd
    movslq %r14d, %rax
    movl (%r13,%rax,4), %eax  # 栈顶下标
    movslq %eax, %rax
    cmpl %r8d, (%rbx,%rax,4)
    jg .LmaxWidthRamppopd
    movslq %r14d, %rax
    movl (%r13,%rax,4), %eax
    movl %ecx, %r9d
    subl %eax, %r9d
    cmpl %r15d, %r9d
    jle .LmaxWidthRamppn
    movl %r9d, %r15d
.LmaxWidthRamppn:
    decl %r14d
    jmp .LmaxWidthRamppop
.LmaxWidthRamppopd:
    decl %ecx
    jmp .LmaxWidthRampscan
.LmaxWidthRampscand:
    movl %r15d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

