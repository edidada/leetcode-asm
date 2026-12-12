# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3637. Trionic Array I
    # bool isTrionic(int *nums, int numsSize)
    # 存在 0 < p < q < n-1，使 [0..p] 严格递增、[p..q] 严格递减、[q..n-1] 严格递增。
    # 三段都必须非空，因此直接沿三段扫描并检查严格性。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl isTrionic
isTrionic:
    # 第一段：严格递增，最多到 n-2
    xorl %eax, %eax  # p = 0
    leal -2(%rsi), %edx
.LisTrionicp_loop:
    cmpl %edx, %eax
    jge .LisTrionicp_done
    movl (%rdi,%rax,4), %ecx
    cmpl 4(%rdi,%rax,4), %ecx
    jge .LisTrionicp_done
    incl %eax
    jmp .LisTrionicp_loop
.LisTrionicp_done:
    testl %eax, %eax
    jz .LisTrionicfalse  # 第一段为空
    # 第二段：严格递减
    movl %eax, %ecx  # q = p
    leal -1(%rsi), %edx
.LisTrionicq_loop:
    cmpl %edx, %ecx
    jge .LisTrionicq_done
    movl (%rdi,%rcx,4), %r8d
    cmpl 4(%rdi,%rcx,4), %r8d
    jle .LisTrionicq_done
    incl %ecx
    jmp .LisTrionicq_loop
.LisTrionicq_done:
    cmpl %eax, %ecx
    je .LisTrionicfalse  # 第二段为空
    cmpl %edx, %ecx
    je .LisTrionicfalse  # 第三段为空
    # 第三段：严格递增直到末尾
.LisTrionicthird:
    cmpl %edx, %ecx
    jge .LisTrionictrue
    movl (%rdi,%rcx,4), %r8d
    cmpl 4(%rdi,%rcx,4), %r8d
    jge .LisTrionicfalse
    incl %ecx
    jmp .LisTrionicthird
.LisTrionictrue:
    movl $1, %eax
    ret
.LisTrionicfalse:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

