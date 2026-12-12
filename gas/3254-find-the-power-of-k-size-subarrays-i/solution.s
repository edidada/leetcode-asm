# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3254. Find the Power of K-Size Subarrays I
    # int *resultsArray(int *nums, int numsSize, int k, int *returnSize)
    # 对每个长度为 k 的窗口，检查是否严格连续递增（后一个等于前一个加一）。
    # 是则答案为窗口最大值（即最后一个元素），否则为 -1。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize
    .bss
    .balign 4
r4_res:
    .zero 1005 * 4
    .text
    .globl resultsArray
resultsArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movq %rcx, %r15  # returnSize
    movl %r13d, %eax
    subl %r14d, %eax
    incl %eax  # out length
    movl %eax, (%r15)
    testl %eax, %eax
    jle .LresultsArraydone
    movl %eax, %r10d  # out length
    xorl %ebx, %ebx  # window start
.LresultsArraywindow:
    cmpl %r10d, %ebx
    jge .LresultsArraydone
    movl $1, %r8d  # valid = true
    movl $1, %ebp  # j = 1
.LresultsArraycheck:
    cmpl %r14d, %ebp
    jge .LresultsArraychecked
    movl %ebx, %ecx
    addl %ebp, %ecx  # idx = s + j
    movl (%r12,%rcx,4), %edx
    decl %ecx
    movl (%r12,%rcx,4), %r11d
    incl %r11d
    cmpl %r11d, %edx
    je .LresultsArraycontinue
    xorl %r8d, %r8d
    jmp .LresultsArraychecked
.LresultsArraycontinue:
    incl %ebp
    jmp .LresultsArraycheck
.LresultsArraychecked:
    testl %r8d, %r8d
    jz .LresultsArraybad
    movl %ebx, %ecx
    addl %r14d, %ecx
    decl %ecx  # s + k - 1
    movl (%r12,%rcx,4), %eax
    jmp .LresultsArraystore
.LresultsArraybad:
    movl $-1, %eax
.LresultsArraystore:
    leaq r4_res(%rip), %rdi
    movl %eax, (%rdi,%rbx,4)
    incl %ebx
    jmp .LresultsArraywindow
.LresultsArraydone:
    leaq r4_res(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

