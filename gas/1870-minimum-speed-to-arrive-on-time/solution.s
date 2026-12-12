# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1870. Minimum Speed to Arrive on Time
    # int minSpeedOnTime(int* dist, int distSize, double hour)
    #
    # 二分速度，用浮点累加判断是否按时到达。
    .text
    .globl minSpeedOnTime
minSpeedOnTime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movsd %xmm0, 16(%rsp)  # hour
    movl %r12d, %eax
    decl %eax
    cvtsi2sdl %eax, %xmm1
    movsd 16(%rsp), %xmm2
    comisd %xmm1, %xmm2
    jbe .LminSpeedOnTimebad  # hour <= n-1 → 不可能
    movl $1, %r14d
    movl $10000000, %r15d
.LminSpeedOnTimebin:
    cmpl %r15d, %r14d
    jge .LminSpeedOnTimebind
    movl %r14d, %eax
    addl %r15d, %eax
    shrl $1, %eax
    movl %eax, (%rsp)
    movl %eax, %edi
    call time70
    movsd 16(%rsp), %xmm2
    comisd %xmm2, %xmm0
    jbe .LminSpeedOnTimeok
    movl (%rsp), %eax
    incl %eax
    movl %eax, %r14d
    jmp .LminSpeedOnTimebin
.LminSpeedOnTimeok:
    movl (%rsp), %eax
    movl %eax, %r15d
    jmp .LminSpeedOnTimebin
.LminSpeedOnTimebind:
    movl %r14d, %eax
    jmp .LminSpeedOnTimeret
.LminSpeedOnTimebad:
    movl $-1, %eax
.LminSpeedOnTimeret:
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # edi = speed；返回 xmm0 = 总耗时（小时）。需要 rbx = dist, r12d = n
time70:
    pushq %rbx
    pushq %r12
    pushq %r13
    movslq %edi, %r13  # speed
    xorpd %xmm0, %xmm0
    xorl %ecx, %ecx
.Ltime70t:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ecx
    jge .Ltime70last
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %r8
    movq %r8, %rax
    xorl %edx, %edx
    divq %r13  # rax = 商, rdx = 余数
    testq %rdx, %rdx
    jz .Ltime70addq
    incq %rax
.Ltime70addq:
    cvtsi2sdq %rax, %xmm1
    addsd %xmm1, %xmm0
    incl %ecx
    jmp .Ltime70t
.Ltime70last:
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movslq (%rbx,%rax,4), %r8
    cvtsi2sdq %r8, %xmm1
    cvtsi2sdq %r13, %xmm2
    divsd %xmm2, %xmm1
    addsd %xmm1, %xmm0
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

