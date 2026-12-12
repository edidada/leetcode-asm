# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3572. Maximize Y-Sum by Picking a Triplet of Distinct X-Values
    # int maxSumDistinctTriplet(int *x, int xSize, int *y, int ySize)
    # 只需维护当前 y 值最大的三个不同 x。遍历每个 (x[i], y[i])：
    #   - 若 x[i] 已在三个候选里，用更大的 y 更新；
    #   - 否则若不足三个就加入，否则替换掉 y 最小的候选。
    # 最终三个候选的 y 之和即为答案；不足三个不同 x 时返回 -1。
    #
    # System V AMD64 ABI: rdi = x, esi = xSize, rdx = y, ecx = ySize
    .text
    .globl maxSumDistinctTriplet
maxSumDistinctTriplet:
    pushq %rbx
    subq $48, %rsp
    # [rsp+0..8]   : 三个 x
    # [rsp+16..32] : 三个 y（64 位）
    movq %rdx, %rsi  # y 指针
    movl %ecx, %edx  # 长度
    xorl %r8d, %r8d  # 候选数量
    xorl %r9d, %r9d  # i
.LmaxSumDistinctTripletloop:
    cmpl %edx, %r9d
    jge .LmaxSumDistinctTripletdone
    movl (%rdi,%r9,4), %r10d  # x[i]
    movslq (%rsi,%r9,4), %r11  # y[i]
    xorl %ecx, %ecx
.LmaxSumDistinctTripletsearch:
    cmpl %r8d, %ecx
    jge .LmaxSumDistinctTripletnot_found
    cmpl %r10d, (%rsp,%rcx,4)
    je .LmaxSumDistinctTripletfound
    incl %ecx
    jmp .LmaxSumDistinctTripletsearch
.LmaxSumDistinctTripletfound:
    cmpq 16(%rsp,%rcx,8), %r11
    jle .LmaxSumDistinctTripletnext
    movq %r11, 16(%rsp,%rcx,8)
    jmp .LmaxSumDistinctTripletnext
.LmaxSumDistinctTripletnot_found:
    cmpl $3, %r8d
    jge .LmaxSumDistinctTripletfull
    movl %r10d, (%rsp,%r8,4)
    movq %r11, 16(%rsp,%r8,8)
    incl %r8d
    jmp .LmaxSumDistinctTripletnext
.LmaxSumDistinctTripletfull:
    xorl %ecx, %ecx  # j
    xorl %ebx, %ebx  # 最小值的下标
    movq 16(%rsp), %rax
.LmaxSumDistinctTripletmin_loop:
    incl %ecx
    cmpl $3, %ecx
    jge .LmaxSumDistinctTripletmin_done
    cmpq 16(%rsp,%rcx,8), %rax
    jle .LmaxSumDistinctTripletmin_loop
    movq 16(%rsp,%rcx,8), %rax
    movl %ecx, %ebx
    jmp .LmaxSumDistinctTripletmin_loop
.LmaxSumDistinctTripletmin_done:
    cmpq %rax, %r11
    jle .LmaxSumDistinctTripletnext
    movl %r10d, (%rsp,%rbx,4)
    movq %r11, 16(%rsp,%rbx,8)
.LmaxSumDistinctTripletnext:
    incl %r9d
    jmp .LmaxSumDistinctTripletloop
.LmaxSumDistinctTripletdone:
    cmpl $3, %r8d
    jl .LmaxSumDistinctTripletimpossible
    movq 16(%rsp), %rax
    addq 24(%rsp), %rax
    addq 32(%rsp), %rax
    jmp .LmaxSumDistinctTripletret
.LmaxSumDistinctTripletimpossible:
    movl $-1, %eax
.LmaxSumDistinctTripletret:
    addq $48, %rsp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

