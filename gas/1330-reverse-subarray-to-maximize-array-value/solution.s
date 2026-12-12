# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1330. Reverse Subarray To Maximize Array Value
    # int maxValueAfterReverse(int* nums, int numsSize)
    #
    # 记 base = Σ|a[i]-a[i-1]|。翻转 [i,j] 的增量只与边界有关：
    #   翻转前缀/后缀可 O(1) 算，内部翻转的最大增量是 2*(max(min(a[i-1],a[i])) - min(max(a[i-1],a[i])))。
    .text
    .globl maxValueAfterReverse
maxValueAfterReverse:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    cmpl $2, %r12d
    jge .LmaxValueAfterReversego
    xorl %eax, %eax
    jmp .LmaxValueAfterReverseret
.LmaxValueAfterReversego:
    xorq %r13, %r13  # base
    movl $1, %ecx
.LmaxValueAfterReversebl:
    cmpl %r12d, %ecx
    jge .LmaxValueAfterReversebd
    movslq (%rbx,%rcx,4), %rax
    movslq -4(%rbx,%rcx,4), %rdx
    subq %rdx, %rax
    movq %rax, %r11
    sarq $63, %r11
    xorq %r11, %rax
    subq %r11, %rax
    addq %rax, %r13
    incl %ecx
    jmp .LmaxValueAfterReversebl
.LmaxValueAfterReversebd:
    movq %r13, (%rsp)  # base
    movq $0, 8(%rsp)  # res
    movq $9223372036854775808, %rax
    movq %rax, 16(%rsp)  # maxLo
    movq $9223372036854775807, %rax
    movq %rax, 24(%rsp)  # minHi
    movl $1, %ecx
.LmaxValueAfterReverseli:
    cmpl %r12d, %ecx
    jge .LmaxValueAfterReverseld
    movslq (%rbx,%rcx,4), %r14  # a[i]
    movslq -4(%rbx,%rcx,4), %r15  # a[i-1]
    # d = |a[i]-a[i-1]|
    movq %r14, %r9
    subq %r15, %r9
    movq %r9, %r11
    sarq $63, %r11
    xorq %r11, %r9
    subq %r11, %r9
    # cand1 = |a[0]-a[i]| - d
    movslq (%rbx), %rax
    movq %rax, %r10
    subq %r14, %r10
    movq %r10, %r11
    sarq $63, %r11
    xorq %r11, %r10
    subq %r11, %r10
    subq %r9, %r10
    cmpq 8(%rsp), %r10
    jle .LmaxValueAfterReversec1
    movq %r10, 8(%rsp)
.LmaxValueAfterReversec1:
    # cand2 = |a[n-1]-a[i-1]| - d
    movl %r12d, %edx
    decl %edx
    movslq (%rbx,%rdx,4), %rax
    movq %rax, %r10
    subq %r15, %r10
    movq %r10, %r11
    sarq $63, %r11
    xorq %r11, %r10
    subq %r11, %r10
    subq %r9, %r10
    cmpq 8(%rsp), %r10
    jle .LmaxValueAfterReversec2
    movq %r10, 8(%rsp)
.LmaxValueAfterReversec2:
    # lo = min(a[i],a[i-1]), hi = max
    movq %r14, %rax
    movq %r15, %rdx
    cmpq %rdx, %rax
    jle .LmaxValueAfterReverseord
    xchgq %rdx, %rax
.LmaxValueAfterReverseord:
    cmpq 16(%rsp), %rax
    jle .LmaxValueAfterReverseml
    movq %rax, 16(%rsp)
.LmaxValueAfterReverseml:
    cmpq 24(%rsp), %rdx
    jge .LmaxValueAfterReversemh
    movq %rdx, 24(%rsp)
.LmaxValueAfterReversemh:
    incl %ecx
    jmp .LmaxValueAfterReverseli
.LmaxValueAfterReverseld:
    movq 16(%rsp), %rax
    subq 24(%rsp), %rax
    addq %rax, %rax  # 2*(maxLo - minHi)
    cmpq 8(%rsp), %rax
    jle .LmaxValueAfterReversefd
    movq %rax, 8(%rsp)
.LmaxValueAfterReversefd:
    movq (%rsp), %rax
    addq 8(%rsp), %rax
.LmaxValueAfterReverseret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

