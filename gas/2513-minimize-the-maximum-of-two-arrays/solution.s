# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2513. Minimize the Maximum of Two Arrays
    # int minimizeSet(int divisor1, int divisor2, int uniqueCnt1, int uniqueCnt2)
    #
    # 二分最大值 x：arr1 可用 x - x/d1 个，arr2 可用 x - x/d2 个，
    # 两个数组互斥还要求前 x 个数中至少 c1+c2 个不属于「d1 或 d2 的倍数」。
    .text
    .globl minimizeSet
minimizeSet:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movl %edi, %r12d  # d1
    movl %esi, %r13d  # d2
    movl %edx, %r14d  # c1
    movl %ecx, %ebx  # c2
    # lcm = d1/g*d2
    movl %r12d, %eax
    movl %r13d, %ecx
.LminimizeSetg:
    testl %ecx, %ecx
    jz .LminimizeSetgd
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .LminimizeSetg
.LminimizeSetgd:
    # eax = gcd
    movl %r12d, %ecx
    xorl %edx, %edx
    movl %eax, %esi
    movl %ecx, %eax
    divl %esi  # eax = d1/g
    movl %r13d, %ecx
    imulq %rax, %rcx  # lcm（64 位）
    # 二分 [1, 2e9]
    movq $1, %r8  # lo
    movq $2000000000, %r9  # hi
.LminimizeSetbs:
    cmpq %r9, %r8
    jge .LminimizeSetbsd
    movq %r8, %r10
    addq %r9, %r10
    shrq $1, %r10  # mid
    # a = mid - mid/d1
    movq %r10, %rax
    xorl %edx, %edx
    divq %r12
    movq %r10, %r11
    subq %rax, %r11  # a
    cmpq %r14, %r11
    jl .LminimizeSetlow
    # b = mid - mid/d2
    movq %r10, %rax
    xorl %edx, %edx
    divq %r13
    movq %r10, %r11
    subq %rax, %r11
    cmpq %rbx, %r11
    jl .LminimizeSetlow
    # c = mid - mid/lcm >= c1+c2
    movq %r10, %rax
    xorl %edx, %edx
    testq %rcx, %rcx
    jz .LminimizeSetnolcm
    divq %rcx
    movq %r10, %r11
    subq %rax, %r11
    jmp .LminimizeSetcmpc
.LminimizeSetnolcm:
    movq %r10, %r11
.LminimizeSetcmpc:
    movl %r14d, %eax
    addl %ebx, %eax
    movslq %eax, %rax
    cmpq %rax, %r11
    jge .LminimizeSethigh
.LminimizeSetlow:
    leaq 1(%r10), %r8
    jmp .LminimizeSetbs
.LminimizeSethigh:
    movq %r10, %r9
    jmp .LminimizeSetbs
.LminimizeSetbsd:
    movq %r8, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

