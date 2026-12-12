# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3326. Minimum Division Operations to Make Array Non Decreasing
    # int minOperations(int *nums, int numsSize)
    # 从右往左处理：除以最大真因数等价于把 x 变成它的最小质因数（一次操作）。
    # 若变换后仍大于右侧数则无解。质数的最小质因数是自身，因此无法变小。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .bss
    .balign 4
t3326_spf:
    .zero 1000005 * 4
t3326_arr:
    .zero 100005 * 4
    .text
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    # 最大值
    xorl %ebx, %ebx
    xorl %ecx, %ecx
.LminOperationsfindmax:
    cmpl %r13d, %ecx
    jge .LminOperationssieve_prep
    movl (%r12,%rcx,4), %eax
    cmpl %ebx, %eax
    jle .LminOperationsfm_next
    movl %eax, %ebx
.LminOperationsfm_next:
    incl %ecx
    jmp .LminOperationsfindmax
.LminOperationssieve_prep:
    leaq t3326_spf(%rip), %r8
    movq %r8, %rdi
    xorl %eax, %eax
    leal 1(%rbx), %ecx
    rep stosl
    movl $2, %ecx
.LminOperationssieve:
    cmpl %ebx, %ecx
    jg .LminOperationsprepare
    cmpl $0, (%r8,%rcx,4)
    jne .LminOperationssnext
    movl %ecx, (%r8,%rcx,4)  # 质数的 SPF 是自己
    movq %rcx, %rax
    imulq %rcx, %rax
    cmpq %rbx, %rax
    jg .LminOperationssnext
    movl %eax, %edx
.LminOperationsmultiples:
    cmpl %ebx, %edx
    jg .LminOperationssnext
    cmpl $0, (%r8,%rdx,4)
    jne .LminOperationsmnext
    movl %ecx, (%r8,%rdx,4)
.LminOperationsmnext:
    addl %ecx, %edx
    jmp .LminOperationsmultiples
.LminOperationssnext:
    incl %ecx
    jmp .LminOperationssieve
.LminOperationsprepare:
    leaq t3326_arr(%rip), %rdi
    movq %r12, %rsi
    movl %r13d, %ecx
    rep movsl
    leaq t3326_arr(%rip), %r9
    movl %r13d, %ecx
    subl $2, %ecx
    xorl %r10d, %r10d  # 操作次数
.LminOperationsback:
    testl %ecx, %ecx
    js .LminOperationsdone
    movl (%r9,%rcx,4), %eax
    movl 4(%r9,%rcx,4), %r11d
    cmpl %r11d, %eax
    jle .LminOperationsset
    # 除以最大真因数等价于把 x 变成它的最小质因数
    movl (%r8,%rax,4), %esi
    cmpl %r11d, %esi
    jg .LminOperationsfail
    movl %esi, %eax
    incl %r10d
.LminOperationsset:
    movl %eax, (%r9,%rcx,4)
    decl %ecx
    jmp .LminOperationsback
.LminOperationsdone:
    movl %r10d, %eax
    jmp .LminOperationsret
.LminOperationsfail:
    movl $-1, %eax
.LminOperationsret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

