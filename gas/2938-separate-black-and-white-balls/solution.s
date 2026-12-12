# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2938. Separate Black and White Balls
    # long long minimumSteps(char* s)
    #
    .text
    .globl minimumSteps
minimumSteps:
    xorl %ecx, %ecx
.LminimumStepslen:
    movslq %ecx, %r8
    cmpb $0, (%rdi,%r8,1)
    je .LminimumStepslend
    incl %ecx
    jmp .LminimumStepslen
.LminimumStepslend:
    xorl %eax, %eax
    xorl %r9d, %r9d
    decl %ecx
.LminimumStepsl:
    testl %ecx, %ecx
    js .LminimumStepsld
    movslq %ecx, %r8
    cmpb $48, (%rdi,%r8,1)
    jne .LminimumStepsone
    incl %r9d
    jmp .LminimumStepsnx
.LminimumStepsone:
    movslq %r9d, %r9
    addq %r9, %rax
.LminimumStepsnx:
    decl %ecx
    jmp .LminimumStepsl
.LminimumStepsld:
    ret
    .section .note.GNU-stack,"",@progbits

