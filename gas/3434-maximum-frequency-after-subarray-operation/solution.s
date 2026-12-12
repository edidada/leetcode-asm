# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3434. Maximum Frequency After Subarray Operation
    # int maxFrequency(int *nums, int numsSize, int k)
    # We only need to maximize the frequency of the value k.  Choose a source
    # value v and add (k - v) to a subarray.  For each v, Kadane's algorithm
    # maximizes count(v) - count(k) over subarrays; add the base count(k).
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, return value eax
    .text
    .globl maxFrequency
maxFrequency:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    xorl %r15d, %r15d  # base = count of k
    xorl %ecx, %ecx
.LmaxFrequencycount_base:
    cmpl %r13d, %ecx
    jge .LmaxFrequencybase_done
    cmpl %r14d, (%r12,%rcx,4)
    jne .LmaxFrequencybase_next
    incl %r15d
.LmaxFrequencybase_next:
    incl %ecx
    jmp .LmaxFrequencycount_base
.LmaxFrequencybase_done:
    movl %r15d, %ebx  # answer starts with base
    movl $1, %ebp  # source value v = 1..50
.LmaxFrequencyvalue_loop:
    cmpl $50, %ebp
    jg .LmaxFrequencydone
    cmpl %r14d, %ebp
    je .LmaxFrequencynext_value
    xorl %r9d, %r9d  # cur
    xorl %r10d, %r10d  # best for this v
    xorl %ecx, %ecx  # i
.LmaxFrequencyscan:
    cmpl %r13d, %ecx
    jge .LmaxFrequencyscan_done
    movl (%r12,%rcx,4), %eax
    cmpl %ebp, %eax
    jne .LmaxFrequencynot_v
    incl %r9d
    jmp .LmaxFrequencyafter_weight
.LmaxFrequencynot_v:
    cmpl %r14d, %eax
    jne .LmaxFrequencyafter_weight
    decl %r9d
.LmaxFrequencyafter_weight:
    testl %r9d, %r9d
    jns .LmaxFrequencypositive
    xorl %r9d, %r9d
.LmaxFrequencypositive:
    cmpl %r10d, %r9d
    cmovgl %r9d, %r10d
    incl %ecx
    jmp .LmaxFrequencyscan
.LmaxFrequencyscan_done:
    movl %r15d, %eax
    addl %r10d, %eax
    cmpl %ebx, %eax
    cmovgl %eax, %ebx
.LmaxFrequencynext_value:
    incl %ebp
    jmp .LmaxFrequencyvalue_loop
.LmaxFrequencydone:
    movl %ebx, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

