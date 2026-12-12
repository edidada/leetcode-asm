# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 923. 3Sum With Multiplicity
    # int threeSumMulti(int* arr, int arrSize, int target)
    #
    # 值域只有 0..100：先统计各值出现次数，再枚举 a<=b<=c 用组合数计算方案数。
    .equ MOD, 1000000007
    .bss
    .balign 4
cnt:
    .zero 101 * 4
    .text
    .globl threeSumMulti
threeSumMulti:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    xorl %ecx, %ecx
.LthreeSumMultiz:
    cmpl $101, %ecx
    jge .LthreeSumMultizd
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LthreeSumMultiz
.LthreeSumMultizd:
    xorl %ecx, %ecx
.LthreeSumMultistat:
    cmpl %r12d, %ecx
    jge .LthreeSumMultistatd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %edx, %rdx
    leaq cnt(%rip), %rdi
    incl (%rdi,%rdx,4)
    incl %ecx
    jmp .LthreeSumMultistat
.LthreeSumMultistatd:
    xorq %r14, %r14  # 答案
    xorl %ebp, %ebp  # a
.LthreeSumMultila:
    cmpl $101, %ebp
    jge .LthreeSumMultidone
    leaq cnt(%rip), %rdi
    movslq %ebp, %rax
    movl (%rdi,%rax,4), %r8d  # cnt[a]
    testl %r8d, %r8d
    jz .LthreeSumMultilanext
    movl %ebp, %r15d  # b
.LthreeSumMultilb:
    cmpl $101, %r15d
    jge .LthreeSumMultilanext
    movslq %r15d, %rax
    movl (%rdi,%rax,4), %r9d  # cnt[b]
    testl %r9d, %r9d
    jz .LthreeSumMultilbnext
    movl %r13d, %ecx
    subl %ebp, %ecx
    subl %r15d, %ecx  # c = target - a - b
    cmpl %r15d, %ecx
    jl .LthreeSumMultilbnext
    cmpl $100, %ecx
    jg .LthreeSumMultilbnext
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %r10d  # cnt[c]
    testl %r10d, %r10d
    jz .LthreeSumMultilbnext
    # 组合数
    cmpl %r15d, %ebp
    je .LthreeSumMultiab_same
    cmpl %ecx, %r15d
    je .LthreeSumMultibc_same
    # 三个都不同：cnt[a]*cnt[b]*cnt[c]
    movq %r8, %rax
    imulq %r9, %rax
    imulq %r10, %rax
    jmp .LthreeSumMultiacc
.LthreeSumMultiab_same:
    cmpl %ecx, %r15d
    jne .LthreeSumMultiab_same_c_diff
    # 三个相同：C(n,3)
    movq %r8, %rax
    movl %r8d, %edx
    decl %edx
    imulq %rdx, %rax
    movl %r8d, %edx
    subl $2, %edx
    imulq %rdx, %rax
    movl $6, %ecx
    xorl %edx, %edx
    divq %rcx
    jmp .LthreeSumMultiacc
.LthreeSumMultiab_same_c_diff:
    # a==b, c 不同：C(cnt[a],2)*cnt[c]
    movq %r8, %rax
    movl %r8d, %edx
    decl %edx
    imulq %rdx, %rax
    shrq $1, %rax
    imulq %r10, %rax
    jmp .LthreeSumMultiacc
.LthreeSumMultibc_same:
    # b==c, a 不同：cnt[a]*C(cnt[b],2)
    movq %r9, %rax
    movl %r9d, %edx
    decl %edx
    imulq %rdx, %rax
    shrq $1, %rax
    imulq %r8, %rax
.LthreeSumMultiacc:
    addq %rax, %r14
    movq %r14, %rax
    xorl %edx, %edx
    movq $1000000007, %rcx
    divq %rcx
    movq %rdx, %r14
.LthreeSumMultilbnext:
    incl %r15d
    jmp .LthreeSumMultilb
.LthreeSumMultilanext:
    incl %ebp
    jmp .LthreeSumMultila
.LthreeSumMultidone:
    movl %r14d, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

