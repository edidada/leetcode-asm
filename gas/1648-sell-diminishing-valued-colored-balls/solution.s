# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1648. Sell Diminishing-Valued Colored Balls
    # int maxProfit(int* inventory, int inventorySize, int orders)
    #
    # 二分出阈值 k：把每个颜色卖到只剩 k 个（或更少）时，卖出的球数不超过 orders；
    # 先把高于 k 的部分用等差数列一次算完，剩下的球都按 k 计价。
    .text
    .globl maxProfit
maxProfit:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movq %rdi, %rbx  # inventory
    movl %esi, %r12d  # n
    movl %edx, %r13d  # orders
    # 最大值
    xorl %r14d, %r14d
    xorl %ecx, %ecx
.LmaxProfitmx:
    cmpl %r12d, %ecx
    jge .LmaxProfitmxd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    cmpl %r14d, %eax
    jle .LmaxProfitmxn
    movl %eax, %r14d
.LmaxProfitmxn:
    incl %ecx
    jmp .LmaxProfitmx
.LmaxProfitmxd:
    # 二分最小的 L 使 f(L) = sum(max(0, h-L)) <= orders
    xorl %r8d, %r8d  # lo
    movl %r14d, %r9d  # hi
.LmaxProfitbin:
    cmpl %r9d, %r8d
    jge .LmaxProfitbind
    movl %r8d, %ebp
    addl %r9d, %ebp
    shrl $1, %ebp  # mid = L
    xorq %r10, %r10  # f(L)
    xorl %ecx, %ecx
.LmaxProfitf:
    cmpl %r12d, %ecx
    jge .LmaxProfitfd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    subl %ebp, %eax
    jle .LmaxProfitfn
    cdqe 
    addq %rax, %r10
.LmaxProfitfn:
    incl %ecx
    jmp .LmaxProfitf
.LmaxProfitfd:
    movslq %r13d, %rax
    cmpq %rax, %r10
    jle .LmaxProfitset_hi
    leal 1(%rbp), %r8d
    jmp .LmaxProfitbin
.LmaxProfitset_hi:
    movl %ebp, %r9d
    jmp .LmaxProfitbin
.LmaxProfitbind:
    # k = r8d；累加高于 k 的部分
    xorq %r15, %r15  # 答案
    xorq %r10, %r10  # 已卖出球数
    xorl %ecx, %ecx
.LmaxProfitacc:
    cmpl %r12d, %ecx
    jge .LmaxProfitaccd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    subl %r8d, %eax
    jle .LmaxProfitan
    cdqe 
    addq %rax, %r10  # sold += h-k
    # term = (h + k + 1) * (h - k) / 2
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %edx  # h
    movl %edx, %esi
    subl %r8d, %esi  # d = h-k
    leal (%rdx,%r8,1), %edi
    incl %edi  # h+k+1
    # 先把偶数因子除以 2
    testl $1, %esi
    jnz .LmaxProfitodd2
    shrl $1, %esi
    jmp .LmaxProfitmul
.LmaxProfitodd2:
    shrl $1, %edi
.LmaxProfitmul:
    movslq %esi, %rax
    movslq %edi, %rdx
    imulq %rdx, %rax  # term
    addq %rax, %r15
    movq %r15, %rax
    xorl %edx, %edx
    movq $1000000007, %r11
    divq %r11
    movq %rdx, %r15
.LmaxProfitan:
    incl %ecx
    jmp .LmaxProfitacc
.LmaxProfitaccd:
    # 剩余球数按 k 计价
    movslq %r13d, %rax
    subq %r10, %rax  # rem
    jle .LmaxProfitdone
    movslq %r8d, %rdx
    imulq %rdx, %rax
    addq %rax, %r15
    movq %r15, %rax
    xorl %edx, %edx
    movq $1000000007, %r11
    divq %r11
    movq %rdx, %r15
.LmaxProfitdone:
    movl %r15d, %eax
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

