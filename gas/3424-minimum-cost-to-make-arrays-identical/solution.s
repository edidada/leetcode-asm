# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3424. Minimum Cost to Make Arrays Identical
    # long long minCost(int *arr, int arrSize, int *brr, int brrSize, int k)
    # 两种方案取较小值：
    #   1. 不动 brr，代价 Σ |arr[i] - brr[i]|；
    #   2. 花 k 把 brr 任意重排（最优是排序后一一对应），
    #      代价 k + Σ |sorted(arr)[i] - sorted(brr)[i]|。
    # 长度不同则无法相同，返回 -1。
    #
    # System V AMD64 ABI: rdi = arr, esi = arrSize, rdx = brr, ecx = brrSize,
    #                     r8d = k
    .bss
    .balign 8
mc_a:
    .zero 100005 * 8
mc_b:
    .zero 100005 * 8
    .text
    .globl minCost
minCost:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # arr
    movq %rdx, %r13  # brr
    movl %esi, %r14d  # n
    cmpl %ecx, %esi
    jne .LminCostimpossible
    movslq %r8d, %r15  # k
    leaq mc_a(%rip), %rbx
    leaq mc_b(%rip), %rbp
    xorl %ecx, %ecx
.LminCostcopy:
    cmpl %r14d, %ecx
    jge .LminCostcopied
    movslq (%r12,%rcx,4), %rax
    movq %rax, (%rbx,%rcx,8)
    movslq (%r13,%rcx,4), %rax
    movq %rax, (%rbp,%rcx,8)
    incl %ecx
    jmp .LminCostcopy
.LminCostcopied:
    # 方案 1
    xorq %r8, %r8
    xorl %ecx, %ecx
.LminCostc1:
    cmpl %r14d, %ecx
    jge .LminCostc1_done
    movslq (%r12,%rcx,4), %rax
    movslq (%r13,%rcx,4), %rdx
    subq %rdx, %rax
    movq %rax, %rsi
    sarq $63, %rsi
    xorq %rsi, %rax
    subq %rsi, %rax  # |差值|
    addq %rax, %r8
    incl %ecx
    jmp .LminCostc1
.LminCostc1_done:
    movq %r8, (%rsp)  # cost1
    movq %rbx, %rdi
    movl %r14d, %esi
    call hs64
    movq %rbp, %rdi
    movl %r14d, %esi
    call hs64
    movq %r15, %r8  # cost2 = k
    xorl %ecx, %ecx
.LminCostc2:
    cmpl %r14d, %ecx
    jge .LminCostc2_done
    movq (%rbx,%rcx,8), %rax
    movq (%rbp,%rcx,8), %rdx
    subq %rdx, %rax
    movq %rax, %rsi
    sarq $63, %rsi
    xorq %rsi, %rax
    subq %rsi, %rax
    addq %rax, %r8
    incl %ecx
    jmp .LminCostc2
.LminCostc2_done:
    movq (%rsp), %rax
    cmpq %rax, %r8
    jg .LminCostout
    movq %r8, %rax
    jmp .LminCostout
.LminCostimpossible:
    movq $-1, %rax
.LminCostout:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # hs64: 升序堆排序，rdi = qword 数组，esi = 元素个数
hs64:
    pushq %rbx
    movl %esi, %r11d
    cmpl $2, %r11d
    jl .Lhs64hdone
    movl %r11d, %ebx
    sarl $1, %ebx
    decl %ebx
.Lhs64hbuild:
    js .Lhs64hext_start
    movl %ebx, %r9d
    movl %r11d, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hbuild
.Lhs64hext_start:
    movl %r11d, %ebx
    decl %ebx
.Lhs64hext:
    testl %ebx, %ebx
    jle .Lhs64hdone
    movq (%rdi), %rax
    movq (%rdi,%rbx,8), %rcx
    movq %rcx, (%rdi)
    movq %rax, (%rdi,%rbx,8)
    xorl %r9d, %r9d
    movl %ebx, %r10d
    call hs64_sift
    decl %ebx
    jmp .Lhs64hext
.Lhs64hdone:
    popq %rbx
    ret
    # rdi = 数组，r9d = 下沉起点，r10d = 堆大小
hs64_sift:
.Lhs64_siftsloop:
    leal 1(%r9,%r9,1), %eax
    cmpl %r10d, %eax
    jge .Lhs64_siftsret
    leal 1(%rax), %edx
    cmpl %r10d, %edx
    jge .Lhs64_siftschild
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%rdx,8), %rsi
    cmpq %rcx, %rsi
    jle .Lhs64_siftschild
    movl %edx, %eax
.Lhs64_siftschild:
    movq (%rdi,%rax,8), %rcx
    movq (%rdi,%r9,8), %rdx
    cmpq %rdx, %rcx
    jle .Lhs64_siftsret
    movq %rcx, (%rdi,%r9,8)
    movq %rdx, (%rdi,%rax,8)
    movl %eax, %r9d
    jmp .Lhs64_siftsloop
.Lhs64_siftsret:
    ret
    .section .note.GNU-stack,"",@progbits

