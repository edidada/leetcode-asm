# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3852. Smallest Pair With Different Frequencies
    # int *minDistinctFreqPair(int *nums, int numsSize, int *returnSize)
    # x 越小越好，所以 x 取最小值那一块；再按值升序找第一个频次不同的块作为 y。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 8
mp_buf:
    .zero 100005 * 4
mp_res:
    .zero 2 * 4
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
    .globl minDistinctFreqPair
minDistinctFreqPair:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    movq %rdx, %r15  # returnSize
    leaq mp_buf(%rip), %r14
    xorl %ecx, %ecx
.LminDistinctFreqPaircopy:
    cmpl %r12d, %ecx
    jge .LminDistinctFreqPairsort
    movl (%rdi,%rcx,4), %eax
    movl %eax, (%r14,%rcx,4)
    incl %ecx
    jmp .LminDistinctFreqPaircopy
.LminDistinctFreqPairsort:
    movq %r14, %rdi
    movl %r12d, %esi
    call sort_ints
    movl (%r14), %r8d  # x0 = 最小值
    xorl %r9d, %r9d  # 游标
    xorl %r11d, %r11d  # f0
.LminDistinctFreqPairfirst:
    cmpl %r12d, %r9d
    jge .LminDistinctFreqPairnone
    movslq %r9d, %rax
    cmpl (%r14,%rax,4), %r8d
    jne .LminDistinctFreqPairfind
    incl %r11d
    incl %r9d
    jmp .LminDistinctFreqPairfirst
.LminDistinctFreqPairfind:
    cmpl %r12d, %r9d
    jge .LminDistinctFreqPairnone
    movl (%r14,%r9,4), %r10d  # 候选值 y
    xorl %r13d, %r13d  # 该块频次
.LminDistinctFreqPairblk:
    cmpl %r12d, %r9d
    jge .LminDistinctFreqPaircmpfreq
    movslq %r9d, %rax
    cmpl (%r14,%rax,4), %r10d
    jne .LminDistinctFreqPaircmpfreq
    incl %r13d
    incl %r9d
    jmp .LminDistinctFreqPairblk
.LminDistinctFreqPaircmpfreq:
    cmpl %r11d, %r13d
    jne .LminDistinctFreqPairfound
    jmp .LminDistinctFreqPairfind
.LminDistinctFreqPairnone:
    movl $-1, mp_res(%rip)
    movl $-1, mp_res+4(%rip)
    jmp .LminDistinctFreqPairout
.LminDistinctFreqPairfound:
    movl %r8d, mp_res(%rip)
    movl %r10d, mp_res+4(%rip)
.LminDistinctFreqPairout:
    movl $2, (%r15)
    leaq mp_res(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

