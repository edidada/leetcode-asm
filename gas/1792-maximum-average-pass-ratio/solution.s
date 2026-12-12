# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1792. Maximum Average Pass Ratio
    # double maxAverageRatio(int** classes, int classesSize, int* classesColSize, int extraStudents)
    #
    # 每次把名额给"增益最大"的班级（双精度比较），O(extra * n)。
    .bss
pas92:
    .zero 100005 * 8
tot92:
    .zero 100005 * 8
    .text
    .globl maxAverageRatio
maxAverageRatio:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx  # classes
    movl %esi, %r12d  # n
    movl %ecx, %r13d  # extraStudents
    leaq pas92(%rip), %r14
    leaq tot92(%rip), %r15
    xorl %ecx, %ecx
.LmaxAverageRatiocp:
    cmpl %r12d, %ecx
    jge .LmaxAverageRatiocpd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    movslq (%rdx), %r8
    movslq 4(%rdx), %r9
    movq %r8, (%r14,%rax,8)
    movq %r9, (%r15,%rax,8)
    incl %ecx
    jmp .LmaxAverageRatiocp
.LmaxAverageRatiocpd:
    xorl %r8d, %r8d  # 剩余名额
.LmaxAverageRatioloop:
    cmpl %r13d, %r8d
    jge .LmaxAverageRatioloopd
    # 找增益最大的班级
    movl $-1, %r9d  # best index
    xorpd %xmm7, %xmm7  # best gain
    xorl %ecx, %ecx
.LmaxAverageRatioscan:
    cmpl %r12d, %ecx
    jge .LmaxAverageRatioscand
    movslq %ecx, %rax
    movq (%r14,%rax,8), %r10  # p
    movq (%r15,%rax,8), %r11  # t
    # gain = (p+1)/(t+1) - p/t = (t-p) / (t*(t+1))
    movq %r11, %rax
    subq %r10, %rax  # t-p
    testq %rax, %rax
    jle .LmaxAverageRationextc
    cvtsi2sdq %rax, %xmm0
    movq %r11, %rax
    imulq %r11, %rax
    addq %r11, %rax  # t*(t+1)
    cvtsi2sdq %rax, %xmm1
    divsd %xmm1, %xmm0
    comisd %xmm7, %xmm0
    jbe .LmaxAverageRationextc
    movsd %xmm0, %xmm7
    movl %ecx, %r9d
.LmaxAverageRationextc:
    incl %ecx
    jmp .LmaxAverageRatioscan
.LmaxAverageRatioscand:
    cmpl $0, %r9d
    jl .LmaxAverageRatioloopd
    movslq %r9d, %rax
    incq (%r14,%rax,8)
    incq (%r15,%rax,8)
    incl %r8d
    jmp .LmaxAverageRatioloop
.LmaxAverageRatioloopd:
    # 求平均
    xorpd %xmm6, %xmm6
    xorl %ecx, %ecx
.LmaxAverageRatioavg:
    cmpl %r12d, %ecx
    jge .LmaxAverageRatioavgd
    movslq %ecx, %rax
    cvtsi2sdq (%r14,%rax,8), %xmm0
    cvtsi2sdq (%r15,%rax,8), %xmm1
    divsd %xmm1, %xmm0
    addsd %xmm0, %xmm6
    incl %ecx
    jmp .LmaxAverageRatioavg
.LmaxAverageRatioavgd:
    cvtsi2sdl %r12d, %xmm1
    divsd %xmm1, %xmm6
    movsd %xmm6, %xmm0
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

