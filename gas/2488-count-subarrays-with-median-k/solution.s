# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2488. Count Subarrays With Median K
    # int countSubarrays(int* nums, int numsSize, int k)
    #
    # 把 >k 记 +1、<k 记 -1、k 记 0。含 k 的子数组中位数为 k 当且仅当区间和为 0。
    # 以 k 的位置为中心，左右各做一次前缀和，用计数表配对。
    .bss
cntS:
    .zero 200005 * 4
    .text
    .globl countSubarrays
countSubarrays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    # 清零计数表
    leaq cntS(%rip), %rdi
    xorl %ecx, %ecx
.LcountSubarraysz:
    cmpl $200005, %ecx
    jge .LcountSubarrayszd
    movl $0, (%rdi,%rcx,4)
    incl %ecx
    jmp .LcountSubarraysz
.LcountSubarrayszd:
    # 找 k 的下标
    xorl %ecx, %ecx
.LcountSubarraysf:
    cmpl %r12d, %ecx
    jge .LcountSubarraysfd
    movslq %ecx, %rax
    cmpl %r13d, (%rbx,%rax,4)
    je .LcountSubarraysfd
    incl %ecx
    jmp .LcountSubarraysf
.LcountSubarraysfd:
    movl %ecx, %r14d  # pos
    # 左侧前缀和（含 pos 本身，k 贡献 0）
    xorl %r8d, %r8d  # 累计和
    movl %r14d, %ecx
.LcountSubarraysl:
    cmpl $0, %ecx
    jl .LcountSubarraysld
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %r13d, %edx
    jl .LcountSubarrayslm
    jg .LcountSubarrayslp
    jmp .LcountSubarrayslgo
.LcountSubarrayslm:
    decl %r8d
    jmp .LcountSubarrayslgo
.LcountSubarrayslp:
    incl %r8d
.LcountSubarrayslgo:
    leaq cntS(%rip), %rdi
    leal 100002(%r8d), %eax
    movslq %eax, %rax
    incl (%rdi,%rax,4)
    decl %ecx
    jmp .LcountSubarraysl
.LcountSubarraysld:
    # 右侧前缀和并配对
    xorl %r8d, %r8d
    xorl %eax, %eax  # ans
    movl %r14d, %ecx
.LcountSubarraysr:
    cmpl %r12d, %ecx
    jge .LcountSubarraysrd
    movslq %ecx, %r11
    movl (%rbx,%r11,4), %edx
    cmpl %r13d, %edx
    jl .LcountSubarraysrm
    jg .LcountSubarraysrp
    jmp .LcountSubarraysrgo
.LcountSubarraysrm:
    decl %r8d
    jmp .LcountSubarraysrgo
.LcountSubarraysrp:
    incl %r8d
.LcountSubarraysrgo:
    # 需要左侧和 == -r8 或 1-r8（偶数长度时中位取左中）
    leaq cntS(%rip), %rdi
    movl $100002, %edx
    subl %r8d, %edx
    movslq %edx, %rdx
    addl (%rdi,%rdx,4), %eax
    movl $100003, %edx
    subl %r8d, %edx
    movslq %edx, %rdx
    addl (%rdi,%rdx,4), %eax
    incl %ecx
    jmp .LcountSubarraysr
.LcountSubarraysrd:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

