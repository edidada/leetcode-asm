# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3659. Partition Array Into K-Distinct Groups
    # bool partitionArray(int *nums, int numsSize, int k)
    # 能分组的充要条件：n 能被 k 整除，且任意元素的出现次数不超过组数 n / k。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 4
freq:
    .zero 100002 * 4
    .text
    .globl partitionArray
partitionArray:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    testl %r14d, %r14d
    jle .LpartitionArrayfalse
    movl %r13d, %eax
    xorl %edx, %edx
    divl %r14d
    testl %edx, %edx  # n % k != 0
    jne .LpartitionArrayfalse
    movl %eax, %r8d  # groups
    leaq freq(%rip), %rbx
    xorl %ecx, %ecx
    xorl %r9d, %r9d  # 最大频次
.LpartitionArrayfill:
    cmpl %r13d, %ecx
    jge .LpartitionArraycheck
    movslq (%r12,%rcx,4), %rax
    movl (%rbx,%rax,4), %edx
    incl %edx
    movl %edx, (%rbx,%rax,4)
    cmpl %r9d, %edx
    jle .LpartitionArraynext
    movl %edx, %r9d
.LpartitionArraynext:
    incl %ecx
    jmp .LpartitionArrayfill
.LpartitionArraycheck:
    cmpl %r8d, %r9d
    jg .LpartitionArrayclean_false
    xorl %ecx, %ecx
.LpartitionArrayclean1:
    cmpl %r13d, %ecx
    jge .LpartitionArraytrue
    movslq (%r12,%rcx,4), %rax
    movl $0, (%rbx,%rax,4)
    incl %ecx
    jmp .LpartitionArrayclean1
.LpartitionArrayclean_false:
    xorl %ecx, %ecx
.LpartitionArrayclean2:
    cmpl %r13d, %ecx
    jge .LpartitionArrayfalse
    movslq (%r12,%rcx,4), %rax
    movl $0, (%rbx,%rax,4)
    incl %ecx
    jmp .LpartitionArrayclean2
.LpartitionArraytrue:
    movl $1, %eax
    jmp .LpartitionArrayret
.LpartitionArrayfalse:
    xorl %eax, %eax
.LpartitionArrayret:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

