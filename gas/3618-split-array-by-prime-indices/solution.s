# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3618. Split Array by Prime Indices
    # long long splitArray(int *nums, int numsSize)
    # 下标为质数的元素计入 A，其余计入 B，返回两和的绝对差；质数判定用试除法。
    #
    # System V AMD64 ABI
    .text
    # edi = v -> eax 是否质数
sa_is_prime:
    cmpl $2, %edi
    jl .Lsa_is_primeno
    movl $2, %ecx
.Lsa_is_primeloop:
    movl %ecx, %eax
    imull %ecx, %eax
    cmpl %edi, %eax
    jg .Lsa_is_primeyes
    movl %edi, %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jz .Lsa_is_primeno
    incl %ecx
    jmp .Lsa_is_primeloop
.Lsa_is_primeyes:
    movl $1, %eax
    ret
.Lsa_is_primeno:
    xorl %eax, %eax
    ret
    .globl splitArray
splitArray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %ebp
    xorq %r12, %r12
    xorq %r13, %r13
    xorl %ecx, %ecx
.LsplitArrayloop:
    cmpl %ebp, %ecx
    jge .LsplitArraydone
    movl %ecx, %edi
    movl %ecx, (%rsp)
    call sa_is_prime
    movl (%rsp), %ecx
    movslq (%rbx,%rcx,4), %rdx
    testl %eax, %eax
    jz .LsplitArrayother
    addq %rdx, %r12
    jmp .LsplitArraynext
.LsplitArrayother:
    addq %rdx, %r13
.LsplitArraynext:
    incl %ecx
    jmp .LsplitArrayloop
.LsplitArraydone:
    movq %r12, %rax
    subq %r13, %rax
    jge .LsplitArrayret
    negq %rax
.LsplitArrayret:
    addq $8, %rsp
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

