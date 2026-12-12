# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3361. Shift Distance Between Two Strings
    # long long shiftDistance(char *s, char *t, int *nextCost, int nextCostSize,
    #                         int *previousCost, int previousCostSize)
    # 把 nextCost / previousCost 重复两遍做前缀和，即可 O(1) 求出任意字母到
    # 任意字母向前或向后的代价，逐位取较小值累加。
    #
    # System V AMD64 ABI: rdi = s, rsi = t, rdx = nextCost, rcx = previousCost
    .bss
    .balign 8
sd_s1:
    .zero 53 * 8
sd_s2:
    .zero 53 * 8
    .text
    .globl shiftDistance
shiftDistance:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %r12  # s
    movq %rsi, %r13  # t
    movq %rdx, %r14  # nextCost
    movq %r8, %r15  # previousCost
    leaq sd_s1(%rip), %rbp
    leaq sd_s2(%rip), %rax
    movq %rax, (%rsp)  # s2 基址
    # 清空前缀和数组
    movq %rbp, %rdi
    xorl %eax, %eax
    movl $53, %ecx
    rep stosq
    movq (%rsp), %rdi
    xorl %eax, %eax
    movl $53, %ecx
    rep stosq
    # s1[i+1] = s1[i] + nextCost[i % 26]
    xorl %r8d, %r8d
.LshiftDistances1_loop:
    cmpl $52, %r8d
    jge .LshiftDistances1_done
    movl %r8d, %r9d
    cmpl $26, %r9d
    jl .LshiftDistances1_idx
    subl $26, %r9d
.LshiftDistances1_idx:
    movl (%r14,%r9,4), %edx
    movq (%rbp,%r8,8), %rax
    addq %rdx, %rax
    movq %rax, 8(%rbp,%r8,8)
    incl %r8d
    jmp .LshiftDistances1_loop
.LshiftDistances1_done:
    movq (%rsp), %r10
    # s2[i+1] = s2[i] + previousCost[(i+1) % 26]
    xorl %r8d, %r8d
.LshiftDistances2_loop:
    cmpl $52, %r8d
    jge .LshiftDistances2_done
    movl %r8d, %r9d
    cmpl $26, %r9d
    jl .LshiftDistances2_mod
    subl $26, %r9d
.LshiftDistances2_mod:
    incl %r9d
    cmpl $26, %r9d
    jl .LshiftDistances2_idx
    xorl %r9d, %r9d
.LshiftDistances2_idx:
    movl (%r15,%r9,4), %edx
    movq (%r10,%r8,8), %rax
    addq %rdx, %rax
    movq %rax, 8(%r10,%r8,8)
    incl %r8d
    jmp .LshiftDistances2_loop
.LshiftDistances2_done:
    xorl %ebx, %ebx  # 总代价
.LshiftDistancechar_loop:
    movzbl (%r12), %eax
    testb %al, %al
    jz .LshiftDistancechar_done
    subl $97, %eax  # x
    movzbl (%r13), %ecx
    subl $97, %ecx  # y
    # 向前：s1[y + (y < x ? 26 : 0)] - s1[x]
    movl %ecx, %edx
    cmpl %eax, %ecx
    jge .LshiftDistanceforward_idx
    addl $26, %edx
.LshiftDistanceforward_idx:
    movq (%rbp,%rdx,8), %r8
    movq (%rbp,%rax,8), %r9
    subq %r9, %r8
    # 向后：s2[x + (x < y ? 26 : 0)] - s2[y]
    movl %eax, %edx
    cmpl %ecx, %eax
    jge .LshiftDistancebackward_idx
    addl $26, %edx
.LshiftDistancebackward_idx:
    movq (%rsp), %r10
    movq (%r10,%rdx,8), %r9
    movq (%r10,%rcx,8), %r11
    subq %r11, %r9
    cmpq %r8, %r9
    cmovlq %r9, %r8
    addq %r8, %rbx
    incq %r12
    incq %r13
    jmp .LshiftDistancechar_loop
.LshiftDistancechar_done:
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

