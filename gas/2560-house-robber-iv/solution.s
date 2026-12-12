# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2560. House Robber IV
    # int minCapability(int* nums, int numsSize, int k)
    #
    # 二分「能力值」capacity：贪心统计在只能偷 nums[i] <= capacity 的房子时，
    # 最多能不挨着偷多少间，数量 >= k 即可行。
    .text
    .globl minCapability
minCapability:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %edx, %r13d  # k
    # lo = min, hi = max
    movl (%rbx), %r8d
    movl (%rbx), %r9d
    xorl %ecx, %ecx
.LminCapabilitymm:
    cmpl %r12d, %ecx
    jge .LminCapabilitymmd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %r8d, %edx
    jge .LminCapabilitym1
    movl %edx, %r8d
.LminCapabilitym1:
    cmpl %r9d, %edx
    jle .LminCapabilitym2
    movl %edx, %r9d
.LminCapabilitym2:
    incl %ecx
    jmp .LminCapabilitymm
.LminCapabilitymmd:
.LminCapabilitybs:
    cmpl %r9d, %r8d
    jge .LminCapabilitybsd
    movl %r8d, %r10d
    addl %r9d, %r10d
    shrl $1, %r10d  # mid
    # 贪心计数
    xorl %r14d, %r14d  # cnt
    xorl %ecx, %ecx  # i
.LminCapabilitycnt:
    cmpl %r12d, %ecx
    jge .LminCapabilitycntd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %r10d, %edx
    jg .LminCapabilityskip
    incl %r14d
    addl $2, %ecx
    jmp .LminCapabilitycnt
.LminCapabilityskip:
    incl %ecx
    jmp .LminCapabilitycnt
.LminCapabilitycntd:
    cmpl %r13d, %r14d
    jge .LminCapabilityhigh
    leal 1(%r10), %r8d
    jmp .LminCapabilitybs
.LminCapabilityhigh:
    movl %r10d, %r9d
    jmp .LminCapabilitybs
.LminCapabilitybsd:
    movl %r8d, %eax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

