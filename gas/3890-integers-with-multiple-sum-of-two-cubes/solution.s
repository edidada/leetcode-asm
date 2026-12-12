# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3890. Integers With Multiple Sum of Two Cubes
    # int *findGoodIntegers(int n, int *returnSize)
    # 枚举起 1 <= a <= b 的所有 a^3 + b^3 <= n，把和登记进表；
    # 排序后统计每个和出现的次数，出现 >= 2 次的就是 good。
    #
    # 说明：为遵守本仓库「不动态分配」的约定，返回值放在静态缓冲区；
    # 上游调用方在测试里只读不写，不做 free。
    #
    # System V AMD64 ABI: edi = n, rsi = returnSize
    .bss
    .balign 8
gi_sums:
    .zero 1000000 * 4
gi_out:
    .zero 100000 * 4
    .text
sift_int:
    leal 1(%r9,%r9,1), %eax
    cmpl %r10d, %eax
    jge .Lsift_intdone
    leal 1(%rax), %edx
    cmpl %r10d, %edx
    jge .Lsift_intcmp
    movl (%rdi,%rax,4), %ecx
    movl (%rdi,%rdx,4), %r11d
    cmpl %r11d, %ecx
    jge .Lsift_intcmp
    movl %edx, %eax
.Lsift_intcmp:
    movl (%rdi,%rax,4), %ecx
    movl (%rdi,%r9,4), %edx
    cmpl %ecx, %edx
    jge .Lsift_intdone
    movl %ecx, (%rdi,%r9,4)
    movl %edx, (%rdi,%rax,4)
    movl %eax, %r9d
    jmp sift_int
.Lsift_intdone:
    ret
sort_ints:
    pushq %rbx
    movl %esi, %r8d
    shrl $1, %r8d
    decl %r8d
.Lsort_intsbuild:
    testl %r8d, %r8d
    js .Lsort_intsprep
    movl %r8d, %r9d
    movl %esi, %r10d
    call sift_int
    decl %r8d
    jmp .Lsort_intsbuild
.Lsort_intsprep:
    movl %esi, %r8d
    decl %r8d
.Lsort_intsextract:
    testl %r8d, %r8d
    jle .Lsort_intsfin
    movl (%rdi), %eax
    movl (%rdi,%r8,4), %ecx
    movl %ecx, (%rdi)
    movl %eax, (%rdi,%r8,4)
    xorl %r9d, %r9d
    movl %r8d, %r10d
    call sift_int
    decl %r8d
    jmp .Lsort_intsextract
.Lsort_intsfin:
    popq %rbx
    ret
    .globl findGoodIntegers
findGoodIntegers:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movq %rsi, %r13  # returnSize
    leaq gi_sums(%rip), %r14
    xorl %r15d, %r15d  # 计数
    movl $1, %ecx  # b = 1
.LfindGoodIntegersouter:
    movslq %ecx, %rax
    imulq %rax, %rax
    imulq %rcx, %rax
    cmpq %r12, %rax  # b^3 > n 则停（a >= 1 已无解）
    jg .LfindGoodIntegerssort
    movl $1, %r8d  # a = 1
.LfindGoodIntegersinner:
    cmpl %ecx, %r8d
    jg .LfindGoodIntegersnextb
    movslq %r8d, %rdx
    imulq %rdx, %rdx
    imulq %r8, %rdx
    addq %rax, %rdx
    cmpq %r12, %rdx
    jg .LfindGoodIntegersnextb  # a 变大和只会更大
    movslq %r15d, %rbx
    movl %edx, (%r14,%rbx,4)
    incl %r15d
    incl %r8d
    jmp .LfindGoodIntegersinner
.LfindGoodIntegersnextb:
    incl %ecx
    jmp .LfindGoodIntegersouter
.LfindGoodIntegerssort:
    movq %r14, %rdi
    movl %r15d, %esi
    testl %esi, %esi
    jz .LfindGoodIntegersempty
    call sort_ints
    leaq gi_out(%rip), %rbx
    movl $0, %r9d  # 输出个数
    xorl %ecx, %ecx
.LfindGoodIntegersgroup:
    cmpl %r15d, %ecx
    jge .LfindGoodIntegersfin
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edx
    xorl %r8d, %r8d
.LfindGoodIntegerscnt:
    cmpl %r15d, %ecx
    jge .LfindGoodIntegersput
    movslq %ecx, %rax
    cmpl (%r14,%rax,4), %edx
    jne .LfindGoodIntegersput
    incl %r8d
    incl %ecx
    jmp .LfindGoodIntegerscnt
.LfindGoodIntegersput:
    cmpl $2, %r8d
    jl .LfindGoodIntegersgroup
    movslq %r9d, %rax
    movl %edx, (%rbx,%rax,4)
    incl %r9d
    jmp .LfindGoodIntegersgroup
.LfindGoodIntegersfin:
    movl %r9d, (%r13)
    movq %rbx, %rax
    jmp .LfindGoodIntegersout
.LfindGoodIntegersempty:
    movl $0, (%r13)
    leaq gi_out(%rip), %rax
.LfindGoodIntegersout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

