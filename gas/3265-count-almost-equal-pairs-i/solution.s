# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3265. Count Almost Equal Pairs I
    # int countPairs(int *nums, int numsSize)
    # 枚举所有数对，把两个数补零到相同长度（10 位）后逐位比较：
    # 不同位数为 0，或恰为 2 且两个不同位上的数字交叉相等（交换一次即可相等）。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl countPairs
countPairs:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rsp, %rbp
    subq $64, %rsp  # bufA [rbp-64..-49], bufB [rbp-48..-33]
    xorl %r10d, %r10d  # ans = 0
    xorl %r8d, %r8d  # i = 0
.LcountPairsouter:
    leal 1(%r8), %eax
    cmpl %esi, %eax
    jge .LcountPairsdone
    movl %eax, %r11d  # j = i + 1
.LcountPairsinner:
    cmpl %esi, %r11d
    jge .LcountPairsnext_i
    # 清空两个 16 字节数字缓冲区（高位补 0）
    xorl %eax, %eax
    movq %rax, -64(%rbp)
    movq %rax, -56(%rbp)
    movq %rax, -48(%rbp)
    movq %rax, -40(%rbp)
    # nums[i] 的数字写入 bufA（低位在前）
    movl (%rdi,%r8,4), %eax
    xorl %ecx, %ecx
    movl $10, %r9d
.LcountPairsex_a:
    xorl %edx, %edx
    divl %r9d
    movb %dl, -64(%rbp,%rcx,1)
    incl %ecx
    testl %eax, %eax
    jnz .LcountPairsex_a
    # nums[j] 的数字写入 bufB
    movl (%rdi,%r11,4), %eax
    xorl %ecx, %ecx
.LcountPairsex_b:
    xorl %edx, %edx
    divl %r9d
    movb %dl, -48(%rbp,%rcx,1)
    incl %ecx
    testl %eax, %eax
    jnz .LcountPairsex_b
    # 固定比较 10 位
    xorl %r13d, %r13d  # k
    xorl %r14d, %r14d  # 不同位数
    xorl %r15d, %r15d  # 第一个不同位
.LcountPairscmp:
    cmpl $10, %r13d
    jge .LcountPairscmp_done
    movb -64(%rbp,%r13,1), %al
    movb -48(%rbp,%r13,1), %dl
    cmpb %dl, %al
    je .LcountPairscmp_next
    incl %r14d
    cmpl $1, %r14d
    jne .LcountPairssecond
    movl %r13d, %r15d
    jmp .LcountPairscmp_next
.LcountPairssecond:
    cmpl $2, %r14d
    jne .LcountPairsnext_j  # 3 位以上不同，一次交换不可能
    movb -64(%rbp,%r15,1), %al
    cmpb -48(%rbp,%r13,1), %al
    jne .LcountPairsnext_j
    movb -48(%rbp,%r15,1), %al
    cmpb -64(%rbp,%r13,1), %al
    jne .LcountPairsnext_j
.LcountPairscmp_next:
    incl %r13d
    jmp .LcountPairscmp
.LcountPairscmp_done:
    testl %r14d, %r14d
    je .LcountPairsok
    cmpl $2, %r14d
    jne .LcountPairsnext_j
.LcountPairsok:
    incl %r10d
.LcountPairsnext_j:
    incl %r11d
    jmp .LcountPairsinner
.LcountPairsnext_i:
    incl %r8d
    jmp .LcountPairsouter
.LcountPairsdone:
    movl %r10d, %eax
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

