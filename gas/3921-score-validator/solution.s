# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3921. Score Validator
    # int *scoreValidator(char **events, int eventsSize, int *returnSize)
    # 逐条处理：数字记分、W 记计数器（到 10 立刻停）、WD/NB 各 +1。
    #
    # System V AMD64 ABI: rdi = events, esi = eventsSize, rdx = returnSize
    .bss
    .balign 8
sc_out:
    .zero 2 * 4
    .text
    .globl scoreValidator
scoreValidator:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdx, %r12  # returnSize
    xorl %r14d, %r14d  # score
    xorl %r15d, %r15d  # counter
    xorl %ecx, %ecx
.LscoreValidatorloop:
    cmpl %esi, %ecx
    jge .LscoreValidatordone
    movslq %ecx, %rax
    movq (%rdi,%rax,8), %rbx  # 事件字符串
    movzbl (%rbx), %eax
    cmpl $87, %eax  # 'W'
    je .LscoreValidatorw
    cmpl $78, %eax  # 'N'
    je .LscoreValidatorone
    subl $48, %eax  # 数字事件
    addl %eax, %r14d
    jmp .LscoreValidatornext
.LscoreValidatorw:
    cmpb $0, 1(%rbx)
    jne .LscoreValidatorone  # "WD"
    incl %r15d
    cmpl $10, %r15d
    jge .LscoreValidatordone
    jmp .LscoreValidatornext
.LscoreValidatorone:
    incl %r14d
.LscoreValidatornext:
    incl %ecx
    jmp .LscoreValidatorloop
.LscoreValidatordone:
    leaq sc_out(%rip), %r13
    movl %r14d, (%r13)
    movl %r15d, 4(%r13)
    movl $2, (%r12)
    movq %r13, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

