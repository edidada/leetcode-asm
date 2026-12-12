# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1248. Count Number of Nice Subarrays
    # int numberOfSubarrays(int* nums, int numsSize, int k)
    #
    # 把偶数看成 0、奇数看成 1，问题变成「和恰为 k 的子数组个数」。
    # 前缀和 + 计数表即可。
    .bss
    .balign 8
ns_cnt:
    .zero 100005 * 4
    .text
    .globl numberOfSubarrays
numberOfSubarrays:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r11d  # k（NASM 中 k 是 SIMD 寄存器名，须换寄存器保存）
    leaq ns_cnt(%rip), %rdi
    movl %r12d, %ecx
    incl %ecx
    xorl %eax, %eax
    rep stosl
    movl $1, ns_cnt(%rip)
    xorl %r8d, %r8d  # 前缀和
    xorl %r9d, %r9d  # 答案
    xorl %ecx, %ecx
.LnumberOfSubarraysl:
    cmpl %r12d, %ecx
    jge .LnumberOfSubarraysd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    andl $1, %eax
    addl %eax, %r8d
    movl %r8d, %edx
    subl %r11d, %edx
    js .LnumberOfSubarraysskip
    leaq ns_cnt(%rip), %rdi
    movslq %edx, %rdx
    addl (%rdi,%rdx,4), %r9d
.LnumberOfSubarraysskip:
    leaq ns_cnt(%rip), %rdi
    movslq %r8d, %rax
    incl (%rdi,%rax,4)
    incl %ecx
    jmp .LnumberOfSubarraysl
.LnumberOfSubarraysd:
    movl %r9d, %eax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

