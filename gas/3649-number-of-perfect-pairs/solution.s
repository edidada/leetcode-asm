# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3649. Number of Perfect Pairs
    # long long perfectPairs(int **points, int pointsSize, int *pointsColSize)
    # 将每个点 (x, y) 变换为 v = max(|x|, |y|)（沿用 perfect pair 的等价形式），
    # 之后一对 (a <= b) 是 perfect pair 当且仅当 b <= 2a。
    # 排序后用双指针统计满足条件的下标对数量。
    #
    # System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize
    .bss
    .balign 8
vals:
    .zero 100005 * 4
    .text
    # 升序排序：rdi = a, esi = n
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
    jle .Lsort_intsdone
    movl (%rdi), %eax
    movl (%rdi,%r8,4), %ecx
    movl %ecx, (%rdi)
    movl %eax, (%rdi,%r8,4)
    xorl %r9d, %r9d
    movl %r8d, %r10d
    call sift_int
    decl %r8d
    jmp .Lsort_intsextract
.Lsort_intsdone:
    popq %rbx
    ret
    .globl perfectPairs
perfectPairs:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %esi, %r12d  # n
    movq %rdi, %r13  # points
    leaq vals(%rip), %r14
    # v = max(|x|, |y|)
    xorl %ecx, %ecx
.LperfectPairscopy:
    cmpl %r12d, %ecx
    jge .LperfectPairscopied
    movq (%r13,%rcx,8), %r8
    movl (%r8), %eax
    movl %eax, %edx
    sarl $31, %edx
    xorl %edx, %eax
    subl %edx, %eax
    movl 4(%r8), %edx
    movl %edx, %r9d
    sarl $31, %r9d
    xorl %r9d, %edx
    subl %r9d, %edx
    cmpl %edx, %eax
    jge .LperfectPairskeep
    movl %edx, %eax
.LperfectPairskeep:
    movl %eax, (%r14,%rcx,4)
    incl %ecx
    jmp .LperfectPairscopy
.LperfectPairscopied:
    movq %r14, %rdi
    movl %r12d, %esi
    call sort_ints
    xorl %r8d, %r8d  # i
    xorl %r9d, %r9d  # j
    xorq %r10, %r10  # 答案
.LperfectPairsloop:
    cmpl %r12d, %r8d
    jge .LperfectPairsdone
    leal 1(%r8), %eax
    cmpl %eax, %r9d
    jge .LperfectPairsj_ok
    movl %eax, %r9d
.LperfectPairsj_ok:
    movslq (%r14,%r8,4), %rax
    addq %rax, %rax  # 2 * vals[i]
.LperfectPairsadvance:
    cmpl %r12d, %r9d
    jge .LperfectPairsadv_done
    movslq (%r14,%r9,4), %rdx
    cmpq %rax, %rdx
    jg .LperfectPairsadv_done
    incl %r9d
    jmp .LperfectPairsadvance
.LperfectPairsadv_done:
    movl %r9d, %eax
    subl %r8d, %eax
    decl %eax
    movslq %eax, %rax
    addq %rax, %r10
    incl %r8d
    jmp .LperfectPairsloop
.LperfectPairsdone:
    movq %r10, %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

