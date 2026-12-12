# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2588. Count the Number of Beautiful Subarrays
    # long long beautifulSubarrays(int* nums, int numsSize)
    #
    # 子数组异或为 0 即「美丽」。统计前缀异或中相等元素对的个数，
    # 用开放寻址哈希表按值计数。
    .bss
hk:
    .zero 1048576 * 4
hc:
    .zero 1048576 * 4
    .text
    .globl beautifulSubarrays
beautifulSubarrays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq hk(%rip), %rdi
    leaq hc(%rip), %rsi
    xorl %ecx, %ecx
.LbeautifulSubarraysz:
    cmpl $1048576, %ecx
    jge .LbeautifulSubarrayszd
    movl $-1, (%rdi,%rcx,4)
    movl $0, (%rsi,%rcx,4)
    incl %ecx
    jmp .LbeautifulSubarraysz
.LbeautifulSubarrayszd:
    xorl %r13d, %r13d  # 前缀异或
    xorq %r14, %r14  # ans
    # 先插入 0
    call ins0
    xorl %ecx, %ecx
.LbeautifulSubarraysl:
    cmpl %r12d, %ecx
    jge .LbeautifulSubarraysld
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    xorl %edx, %r13d
    # 查找/插入 r13d
    movl %r13d, %eax
    imull $2654435761, %eax, %eax
    shrl $12, %eax
    andl $1048575, %eax
    leaq hk(%rip), %rdi
    leaq hc(%rip), %rsi
.LbeautifulSubarraysprobe:
    movslq %eax, %rdx
    movl (%rdi,%rdx,4), %r8d
    cmpl $-1, %r8d
    je .LbeautifulSubarraysempty
    cmpl %r13d, %r8d
    je .LbeautifulSubarrayshit
    incl %eax
    andl $1048575, %eax
    jmp .LbeautifulSubarraysprobe
.LbeautifulSubarraysempty:
    movl %r13d, (%rdi,%rdx,4)
    movl $1, (%rsi,%rdx,4)
    jmp .LbeautifulSubarraysnx
.LbeautifulSubarrayshit:
    movslq %r8d, %r8
    movl (%rsi,%rdx,4), %r9d
    movslq %r9d, %r9
    addq %r9, %r14
    incl (%rsi,%rdx,4)
.LbeautifulSubarraysnx:
    incl %ecx
    jmp .LbeautifulSubarraysl
.LbeautifulSubarraysld:
    movq %r14, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
ins0:
    movl $0, %eax
    leaq hk(%rip), %rdi
    leaq hc(%rip), %rsi
    movl $0, (%rdi)
    movl $1, (%rsi)
    ret
    .section .note.GNU-stack,"",@progbits

