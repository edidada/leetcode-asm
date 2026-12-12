# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3255. Find the Power of K-Size Subarrays II
    # int *resultsArray(int *nums, int numsSize, int k, int *returnSize)
    # 预处理 run[i]：以 i 结尾的连续 +1 段长度。
    # 窗口 [s, s+k-1] 有定义当且仅当 run[s+k-1] >= k，
    # 此时答案为 nums[s+k-1]，否则为 -1。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize
    .bss
    .balign 4
r5_run:
    .zero 100005 * 4
r5_res:
    .zero 100005 * 4
    .text
    .globl resultsArray
resultsArray:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movq %rcx, %r15  # returnSize
    leaq r5_run(%rip), %rdi
    movl $1, (%rdi)
    movl $1, %ecx
.LresultsArraybuild:
    cmpl %r13d, %ecx
    jge .LresultsArraybuilt
    movl (%r12,%rcx,4), %eax
    movl -4(%r12,%rcx,4), %edx
    incl %edx
    cmpl %edx, %eax
    jne .LresultsArraynew_run
    movl -4(%rdi,%rcx,4), %eax
    incl %eax
    jmp .LresultsArraystore_run
.LresultsArraynew_run:
    movl $1, %eax
.LresultsArraystore_run:
    movl %eax, (%rdi,%rcx,4)
    incl %ecx
    jmp .LresultsArraybuild
.LresultsArraybuilt:
    movl %r13d, %eax
    subl %r14d, %eax
    incl %eax
    movl %eax, (%r15)
    testl %eax, %eax
    jle .LresultsArraydone
    movl %eax, %r10d
    xorl %ebx, %ebx
.LresultsArraywindow:
    cmpl %r10d, %ebx
    jge .LresultsArraydone
    movl %ebx, %ecx
    addl %r14d, %ecx
    decl %ecx  # s + k - 1
    movl (%rdi,%rcx,4), %edx
    cmpl %r14d, %edx
    jl .LresultsArraybad
    movl (%r12,%rcx,4), %eax
    jmp .LresultsArraystore
.LresultsArraybad:
    movl $-1, %eax
.LresultsArraystore:
    leaq r5_res(%rip), %rsi
    movl %eax, (%rsi,%rbx,4)
    incl %ebx
    jmp .LresultsArraywindow
.LresultsArraydone:
    leaq r5_res(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

