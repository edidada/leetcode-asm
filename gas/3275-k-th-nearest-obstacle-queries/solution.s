# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3275. K-th Nearest Obstacle Queries
    # int *resultsArray(int **queries, int queriesSize, int *queriesColSize,
    #                   int k, int *returnSize)
    # 维护一个大小为 k 的大顶堆，保存目前最近的 k 个距离平方；
    # 堆顶就是第 k 近的距离（不足 k 个时返回 -1）。
    #
    # System V AMD64 ABI: rdi = queries, esi = queriesSize, rdx = queriesColSize,
    #                     ecx = k, r8 = returnSize, 返回值 rax
    .bss
    .balign 16
kn_heap:
    .zero 100000 * 8
kn_out:
    .zero 100000 * 4
kn_size:
    .zero 1 * 4
    .text
    # edi = 下标，向上调整
sift_up:
    leaq kn_heap(%rip), %r8
.Lsift_uploop:
    testl %edi, %edi
    jz .Lsift_updone
    movl %edi, %eax
    decl %eax
    shrl $1, %eax  # parent
    movslq %edi, %r9
    movslq %eax, %r10
    movq (%r8,%r9,8), %r11
    movq (%r8,%r10,8), %rcx
    cmpq %rcx, %r11
    jle .Lsift_updone
    movq %rcx, (%r8,%r9,8)
    movq %r11, (%r8,%r10,8)
    movl %eax, %edi
    jmp .Lsift_uploop
.Lsift_updone:
    ret
    # edi = 下标，向下调整
sift_down:
    leaq kn_heap(%rip), %r8
    movl kn_size(%rip), %esi
.Lsift_downloop:
    leal 1(%rdi,%rdi,1), %eax
    cmpl %esi, %eax
    jge .Lsift_downdone
    movl %eax, %r9d
    leal 1(%rax), %edx
    cmpl %esi, %edx
    jge .Lsift_downhave
    movslq %eax, %r10
    movslq %edx, %r11
    movq (%r8,%r10,8), %rcx
    movq (%r8,%r11,8), %rax
    cmpq %rcx, %rax
    jle .Lsift_downhave
    movl %edx, %r9d
.Lsift_downhave:
    movslq %r9d, %r10
    movslq %edi, %r11
    movq (%r8,%r10,8), %rax
    movq (%r8,%r11,8), %rcx
    cmpq %rcx, %rax
    jle .Lsift_downdone
    movq %rax, (%r8,%r11,8)
    movq %rcx, (%r8,%r10,8)
    movl %r9d, %edi
    jmp .Lsift_downloop
.Lsift_downdone:
    ret
    .globl resultsArray
resultsArray:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %ecx, %r15d  # k
    movq %rdi, %rbx  # queries
    movl %esi, %r12d  # queriesSize
    movl %esi, (%r8)  # *returnSize
    leaq kn_out(%rip), %rdi
    xorl %eax, %eax
    movl %r12d, %ecx
    rep stosl
    leaq kn_heap(%rip), %rdi
    xorl %eax, %eax
    movl %r15d, %ecx
    rep stosq
    movl $0, kn_size(%rip)
    xorl %r13d, %r13d  # q
.LresultsArrayloop:
    cmpl %r12d, %r13d
    jge .LresultsArraydone
    movq (%rbx,%r13,8), %rax
    movslq (%rax), %r8
    movslq 4(%rax), %r9
    imulq %r8, %r8
    imulq %r9, %r9
    addq %r9, %r8  # 距离平方
    movl kn_size(%rip), %r14d
    cmpl %r15d, %r14d
    jge .LresultsArrayfull
    leaq kn_heap(%rip), %rdi
    movslq %r14d, %rcx
    movq %r8, (%rdi,%rcx,8)
    incl %r14d
    movl %r14d, kn_size(%rip)
    leal -1(%r14), %edi
    call sift_up
    leaq kn_out(%rip), %rax
    movl $-1, %ecx
    cmpl %r15d, %r14d
    jne .LresultsArraystore
    leaq kn_heap(%rip), %rdx
    movl (%rdx), %ecx
    jmp .LresultsArraystore
.LresultsArrayfull:
    leaq kn_heap(%rip), %rdx
    cmpq (%rdx), %r8
    jge .LresultsArrayans_full
    movq %r8, (%rdx)
    xorl %edi, %edi
    call sift_down
.LresultsArrayans_full:
    leaq kn_out(%rip), %rax
    leaq kn_heap(%rip), %rdx
    movl (%rdx), %ecx
.LresultsArraystore:
    movl %ecx, (%rax,%r13,4)
    incl %r13d
    jmp .LresultsArrayloop
.LresultsArraydone:
    leaq kn_out(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

