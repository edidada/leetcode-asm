# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3824. Minimum K to Reduce Array Within Limit
    # int minimumK(int *nums, int numsSize)
    # nonPositive(nums, k) = sum(ceil(nums[i]/k))，随 k 单调下降，而 k^2 单调上升，
    # 因此对 k 做二分：找到最小的 k 使 sum(ceil(nums[i]/k)) <= k*k。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl minimumK
minimumK:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    xorl %r14d, %r14d  # 最大元素
    xorl %ecx, %ecx
.LminimumKmx:
    cmpl %r13d, %ecx
    jge .LminimumKhi
    movl (%r12,%rcx,4), %eax
    cmpl %r14d, %eax
    jle .LminimumKmx_next
    movl %eax, %r14d
.LminimumKmx_next:
    incl %ecx
    jmp .LminimumKmx
.LminimumKhi:
    movl %r14d, %r15d  # hi = max(maxv, n)
    cmpl %r13d, %r15d
    jge .LminimumKsearch
    movl %r13d, %r15d
.LminimumKsearch:
    movl $1, %ebx  # lo
.LminimumKloop:
    cmpl %r15d, %ebx
    jge .LminimumKdone
    movl %ebx, %eax
    addl %r15d, %eax
    shrl $1, %eax  # mid
    movl %eax, %r8d  # 保存 mid
    movslq %eax, %r9
    # sum ceil(nums[i]/mid)
    xorq %r10, %r10
    xorl %ecx, %ecx
.LminimumKsum:
    cmpl %r13d, %ecx
    jge .LminimumKcmp
    movslq (%r12,%rcx,4), %rax
    xorl %edx, %edx
    addq %r9, %rax
    decq %rax
    divq %r9  # (a + mid - 1) / mid
    addq %rax, %r10
    incl %ecx
    jmp .LminimumKsum
.LminimumKcmp:
    movq %r9, %rax
    imulq %r9, %rax  # mid^2
    cmpq %rax, %r10
    jg .LminimumKraise
    movl %r8d, %r15d  # hi = mid
    jmp .LminimumKloop
.LminimumKraise:
    leal 1(%r8), %ebx  # lo = mid + 1
    jmp .LminimumKloop
.LminimumKdone:
    movl %ebx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

