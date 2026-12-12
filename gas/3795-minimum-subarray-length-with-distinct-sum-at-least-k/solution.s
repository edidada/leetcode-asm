# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3795. Minimum Subarray Length With Distinct Sum At Least K
    # int minLength(int *nums, int numsSize, int k)
    # 滑动窗口维护「窗口内不同值之和」，一旦 >= k 就尝试收缩左端并更新最短长度。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 4
sw_cnt:
    .zero 100002 * 4
    .text
    .globl minLength
minLength:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movslq %edx, %r14  # k
    leaq sw_cnt(%rip), %r15
    xorl %eax, %eax
.LminLengthclr:
    cmpl $100002, %eax
    jge .LminLengthgo
    movl $0, (%r15,%rax,4)
    incl %eax
    jmp .LminLengthclr
.LminLengthgo:
    xorl %r10d, %r10d  # 不同值之和
    xorl %ebx, %ebx  # 左端
    movl $2147483647, %r9d  # 答案
    xorl %ecx, %ecx  # 右端
.LminLengthexpand:
    cmpl %r13d, %ecx
    jge .LminLengthfin
    movslq (%r12,%rcx,4), %rax
    incl (%r15,%rax,4)
    cmpl $1, (%r15,%rax,4)
    jne .LminLengthno_add
    addq %rax, %r10
.LminLengthno_add:
    # 收缩
.LminLengthshrink:
    cmpq %r14, %r10
    jl .LminLengthnext
    movl %ecx, %eax
    subl %ebx, %eax
    incl %eax
    cmpl %r9d, %eax
    jge .LminLengthdrop
    movl %eax, %r9d
.LminLengthdrop:
    movslq (%r12,%rbx,4), %rax
    decl (%r15,%rax,4)
    cmpl $0, (%r15,%rax,4)
    jne .LminLengthdrop_done
    subq %rax, %r10
.LminLengthdrop_done:
    incl %ebx
    jmp .LminLengthshrink
.LminLengthnext:
    incl %ecx
    jmp .LminLengthexpand
.LminLengthfin:
    cmpl $2147483647, %r9d
    jne .LminLengthret
    movl $-1, %eax
    jmp .LminLengthout
.LminLengthret:
    movl %r9d, %eax
.LminLengthout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

