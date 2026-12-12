# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1383. Maximum Performance of a Team
    # int maxPerformance(int n, int* speed, int speedSize, int* efficiency,
    #                    int efficiencySize, int k)
    #
    # 把 (效率, 下标) 打包排序，按效率从大到小扫：
    # 用一个容量为 k 的小根堆维护已选中的速度，堆和 * 当前效率 即为候选答案。
    .bss
    .balign 16
pk83:
    .zero 100005 * 8
hp83:
    .zero 100005 * 4
    .text
    # int cmp83(const void* a, const void* b)：按打包值降序
cmp83:
    movq (%rdi), %rax
    movq (%rsi), %rdx
    cmpq %rdx, %rax
    jg .Lcmp83gt
    jl .Lcmp83lt
    xorl %eax, %eax
    ret
.Lcmp83gt:
    movl $-1, %eax
    ret
.Lcmp83lt:
    movl $1, %eax
    ret
    .globl maxPerformance
maxPerformance:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rsi, %rbx  # speed
    movl %edx, %r12d  # speedSize
    movq %rcx, %r13  # efficiency
    movl %r9d, %r14d  # k
    leaq pk83(%rip), %r8
    xorl %ecx, %ecx
.LmaxPerformancep:
    cmpl %r12d, %ecx
    jge .LmaxPerformancepd
    movslq %ecx, %rax
    movslq (%r13,%rax,4), %rdx
    shlq $20, %rdx
    orq %rax, %rdx
    movq %rdx, (%r8,%rcx,8)
    incl %ecx
    jmp .LmaxPerformancep
.LmaxPerformancepd:
    leaq pk83(%rip), %rdi
    movslq %r12d, %rsi
    movl $8, %edx
    leaq cmp83(%rip), %rcx
    call qsort@PLT
    leaq pk83(%rip), %r8
    leaq hp83(%rip), %r9
    xorl %r10d, %r10d  # 堆大小
    xorq %r11, %r11  # 速度和
    xorq %r15, %r15  # 答案
    xorl %ebp, %ebp  # i
.LmaxPerformancelp:
    cmpl %r12d, %ebp
    jge .LmaxPerformancefin
    movslq %ebp, %rax
    movq (%r8,%rax,8), %rdx
    movq %rdx, %rax
    andq $1048575, %rax  # 原始下标
    shrq $20, %rdx  # 效率
    movq %rdx, (%rsp)
    movl (%rbx,%rax,4), %edi  # 速度
    cmpl %r14d, %r10d
    jge .LmaxPerformancefull
    # 入堆（上浮）
    movl %r10d, %esi
    incl %r10d
.LmaxPerformancesu:
    testl %esi, %esi
    jz .LmaxPerformancesud
    movl %esi, %eax
    decl %eax
    shrl $1, %eax
    movl (%r9,%rax,4), %ecx
    cmpl %edi, %ecx
    jle .LmaxPerformancesud
    movl %ecx, (%r9,%rsi,4)
    movl %eax, %esi
    jmp .LmaxPerformancesu
.LmaxPerformancesud:
    movl %edi, (%r9,%rsi,4)
    movslq %edi, %rax
    addq %rax, %r11
    jmp .LmaxPerformancechk
.LmaxPerformancefull:
    movl (%r9), %eax
    cmpl %edi, %eax
    jge .LmaxPerformancechk
    movslq %eax, %rcx
    subq %rcx, %r11
    movslq %edi, %rcx
    addq %rcx, %r11
    movl %edi, (%r9)
    xorl %esi, %esi
.LmaxPerformancesd:
    leal (%rsi,%rsi,1), %ecx
    incl %ecx
    cmpl %r10d, %ecx
    jge .LmaxPerformancesdd
    movl %ecx, %edx
    incl %edx
    cmpl %r10d, %edx
    jge .LmaxPerformancesdc
    movl (%r9,%rdx,4), %eax
    cmpl (%r9,%rcx,4), %eax
    jge .LmaxPerformancesdc
    movl %edx, %ecx
.LmaxPerformancesdc:
    movl (%r9,%rcx,4), %eax
    cmpl %edi, %eax
    jge .LmaxPerformancesdd
    movl %eax, (%r9,%rsi,4)
    movl %ecx, %esi
    jmp .LmaxPerformancesd
.LmaxPerformancesdd:
    movl %edi, (%r9,%rsi,4)
.LmaxPerformancechk:
    movq %r11, %rax
    imulq (%rsp), %rax
    cmpq %r15, %rax
    jle .LmaxPerformancenx
    movq %rax, %r15
.LmaxPerformancenx:
    incl %ebp
    jmp .LmaxPerformancelp
.LmaxPerformancefin:
    movq %r15, %rax
    xorl %edx, %edx
    movq $1000000007, %rcx
    divq %rcx
    movq %rdx, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

