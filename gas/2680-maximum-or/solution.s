# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2680. Maximum OR
    # long long maximumOr(int* nums, int numsSize, int k)
    #
    # 枚举被左移的元素：pre[i] | (nums[i] << k) | suf[i+1]，取最大。
    .bss
pre2680:
    .zero 100005 * 4
suf2680:
    .zero 100005 * 4
    .text
    .globl maximumOr
maximumOr:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d  # k
    leaq pre2680(%rip), %r10
    xorl %eax, %eax
    xorl %ecx, %ecx
.LmaximumOrp:
    cmpl %r12d, %ecx
    jge .LmaximumOrpd
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r8d
    orl %r8d, %eax
    movl %eax, (%r10,%rdx,4)
    incl %ecx
    jmp .LmaximumOrp
.LmaximumOrpd:
    leaq suf2680(%rip), %r11
    xorl %eax, %eax
    movl %r12d, %ecx
    decl %ecx
.LmaximumOrs:
    cmpl $0, %ecx
    jl .LmaximumOrsd
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r8d
    orl %r8d, %eax
    movl %eax, (%r11,%rdx,4)
    decl %ecx
    jmp .LmaximumOrs
.LmaximumOrsd:
    xorq %r14, %r14  # ans
    xorl %r9d, %r9d  # i
.LmaximumOrm:
    cmpl %r12d, %r9d
    jge .LmaximumOrmd
    movslq %r9d, %rax
    movl (%rbx,%rax,4), %r8d
    movq %r8, %r8
    movl %r13d, %ecx
    shlq %cl, %r8
    # pre[i-1]（不含 i）
    testq %rax, %rax
    jz .LmaximumOrnopre
    leaq -1(%rax), %rdx
    movl (%r10,%rdx,4), %edx
    orq %rdx, %r8
.LmaximumOrnopre:
    leaq 1(%rax), %rdx
    cmpq %r12, %rdx
    jge .LmaximumOrcmp
    movl (%r11,%rdx,4), %edx
    orq %rdx, %r8
.LmaximumOrcmp:
    cmpq %r14, %r8
    jle .LmaximumOrnx
    movq %r8, %r14
.LmaximumOrnx:
    incl %r9d
    jmp .LmaximumOrm
.LmaximumOrmd:
    movq %r14, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

