# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4125. Find the Mirror Exception
    # int findMirrorException(int *nums, int numsSize)
    # 对每个数求"反转后忽略前导零"的值，若该值不在数组中（含自身），它就是 Mirror Exception。
    #
    # System V AMD64 ABI: rdi = nums, esi = n
    .text
    .globl findMirrorException
findMirrorException:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    xorl %ebx, %ebx  # i
.LfindMirrorExceptionouter:
    cmpl %r13d, %ebx
    jge .LfindMirrorExceptionnone
    movslq %ebx, %rax
    movl (%r12,%rax,4), %r14d  # 当前值
    # 反转数字（忽略前导零）
    movl %r14d, %eax
    xorl %r15d, %r15d  # 反转结果
    movl $10, %ecx
.LfindMirrorExceptionrev:
    testl %eax, %eax
    jz .LfindMirrorExceptionrevdone
    xorl %edx, %edx
    divl %ecx
    imull $10, %r15d, %r15d
    addl %edx, %r15d
    jmp .LfindMirrorExceptionrev
.LfindMirrorExceptionrevdone:
    # 在数组中查找 r15d
    xorl %r8d, %r8d
.LfindMirrorExceptionfind:
    cmpl %r13d, %r8d
    jge .LfindMirrorExceptionmissing
    movslq %r8d, %rax
    cmpl %r15d, (%r12,%rax,4)
    je .LfindMirrorExceptionnexti
    incl %r8d
    jmp .LfindMirrorExceptionfind
.LfindMirrorExceptionmissing:
    movl %r14d, %eax
    jmp .LfindMirrorExceptionret
.LfindMirrorExceptionnexti:
    incl %ebx
    jmp .LfindMirrorExceptionouter
.LfindMirrorExceptionnone:
    movl $-1, %eax
.LfindMirrorExceptionret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

