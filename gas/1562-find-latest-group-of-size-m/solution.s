# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1562. Find Latest Group of Size M
    # int findLatestStep(int* arr, int arrSize, int m)
    #
    # 端点长度法：len[] 只在区间端点处有效，cnt[] 记录每种长度的区间个数。
    .bss
len62:
    .zero 100010 * 4
cnt62:
    .zero 100010 * 4
on62:
    .zero 100010 * 1
    .text
    .globl findLatestStep
findLatestStep:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # m
    leaq on62(%rip), %r8
    leaq len62(%rip), %r9
    leaq cnt62(%rip), %r14
    movq %r8, (%rsp)
    movq %r9, 8(%rsp)
    xorl %ecx, %ecx
    movl %r12d, %eax
    incl %eax
.LfindLatestStepz:
    cmpl %eax, %ecx
    jge .LfindLatestStepzd
    movslq %ecx, %rdx
    movl $0, (%r14,%rdx,4)
    movb $0, (%r8,%rdx,1)
    incl %ecx
    jmp .LfindLatestStepz
.LfindLatestStepzd:
    movl $-1, 16(%rsp)  # 答案
    xorl %r15d, %r15d  # 序号
.LfindLatestStepstep:
    cmpl %r12d, %r15d
    jge .LfindLatestStepdone
    movslq %r15d, %rax
    movl (%rbx,%rax,4), %edi  # p
    movq (%rsp), %r8
    movq 8(%rsp), %r9
    movslq %edi, %rax
    movb $1, (%r8,%rax,1)
    xorl %r10d, %r10d  # la
    xorl %r11d, %r11d  # ra
    movl %edi, %edx
    decl %edx
    testl %edx, %edx
    jle .LfindLatestStepnoleft
    movslq %edx, %rcx
    cmpb $0, (%r8,%rcx,1)
    je .LfindLatestStepnoleft
    movl (%r9,%rcx,4), %r10d
.LfindLatestStepnoleft:
    movl %edi, %edx
    incl %edx
    cmpl %r12d, %edx
    jg .LfindLatestStepnoright
    movslq %edx, %rcx
    cmpb $0, (%r8,%rcx,1)
    je .LfindLatestStepnoright
    movl (%r9,%rcx,4), %r11d
.LfindLatestStepnoright:
    # total = la + ra + 1
    movl %r10d, %esi
    addl %r11d, %esi
    incl %esi
    testl %r10d, %r10d
    jz .LfindLatestStepnl2
    movslq %r10d, %rcx
    decl (%r14,%rcx,4)
.LfindLatestStepnl2:
    testl %r11d, %r11d
    jz .LfindLatestStepnr2
    movslq %r11d, %rcx
    decl (%r14,%rcx,4)
.LfindLatestStepnr2:
    movslq %esi, %rcx
    incl (%r14,%rcx,4)
    # len[p-la] = total
    movl %edi, %ecx
    subl %r10d, %ecx
    movslq %ecx, %rcx
    movl %esi, (%r9,%rcx,4)
    # len[p+ra] = total
    movl %edi, %ecx
    addl %r11d, %ecx
    movslq %ecx, %rcx
    movl %esi, (%r9,%rcx,4)
    movslq %edi, %rcx
    movl %esi, (%r9,%rcx,4)
    # 检查 cnt[m]
    movslq %r13d, %rcx
    cmpl $0, (%r14,%rcx,4)
    jle .LfindLatestStepnx
    movl %r15d, %eax
    incl %eax
    movl %eax, 16(%rsp)
.LfindLatestStepnx:
    incl %r15d
    jmp .LfindLatestStepstep
.LfindLatestStepdone:
    movl 16(%rsp), %eax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

