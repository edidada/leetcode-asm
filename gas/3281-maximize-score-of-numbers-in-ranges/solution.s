# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3281. Maximize Score of Numbers in Ranges
    # int maxPossibleScore(int *start, int startSize, int d)
    # 排序后二分最小间距 g：贪心取 x0 = start[0]，之后 x_i = max(x_{i-1}+g, start[i])，
    # 并检查 x_i <= start[i] + d。
    #
    # System V AMD64 ABI: rdi = start, esi = startSize, edx = d, 返回值 eax
    .bss
    .balign 16
mx_st:
    .zero 100000 * 4
mx_n:
    .zero 1 * 4
mx_d:
    .zero 1 * 4
    .text
    # 整数升序大顶堆下滤：edi = root, esi = end
sift_int:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %r12d
    movl %esi, %r13d
.Lsift_intloop:
    leal 1(%r12,%r12,1), %ebx
    cmpl %r13d, %ebx
    jg .Lsift_intdone
    leal 1(%rbx), %eax
    cmpl %r13d, %eax
    jg .Lsift_inthave
    leaq mx_st(%rip), %r8
    movslq %ebx, %r9
    movslq %eax, %r10
    movl (%r8,%r9,4), %ecx
    movl (%r8,%r10,4), %edx
    cmpl %ecx, %edx
    jle .Lsift_inthave
    incl %ebx
.Lsift_inthave:
    leaq mx_st(%rip), %r8
    movslq %ebx, %r9
    movslq %r12d, %r10
    movl (%r8,%r9,4), %ecx
    movl (%r8,%r10,4), %edx
    cmpl %edx, %ecx
    jle .Lsift_intdone
    movl %edx, (%r8,%r9,4)
    movl %ecx, (%r8,%r10,4)
    movl %ebx, %r12d
    jmp .Lsift_intloop
.Lsift_intdone:
    popq %r13
    popq %r12
    popq %rbx
    ret
    # 检查间距 gap（edi）是否可行
check_gap:
    leaq mx_st(%rip), %r8
    movslq mx_n(%rip), %r9
    movslq %edi, %r10
    movslq (%r8), %rax  # cur
    movl $1, %ecx
.Lcheck_gaploop:
    cmpl %r9d, %ecx
    jge .Lcheck_gaptrue
    addq %r10, %rax
    movslq (%r8,%rcx,4), %rdx
    cmpq %rdx, %rax
    jge .Lcheck_gapnolow
    movq %rdx, %rax
.Lcheck_gapnolow:
    movslq mx_d(%rip), %r11
    addq %r11, %rdx
    cmpq %rdx, %rax
    jg .Lcheck_gapfalse
    incl %ecx
    jmp .Lcheck_gaploop
.Lcheck_gaptrue:
    movl $1, %eax
    ret
.Lcheck_gapfalse:
    xorl %eax, %eax
    ret
    .globl maxPossibleScore
maxPossibleScore:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # start
    movl %esi, %r13d  # n
    movl %esi, mx_n(%rip)
    movl %edx, mx_d(%rip)
    cmpl $1, %r13d
    jle .LmaxPossibleScorezero
    leaq mx_st(%rip), %rdi
    xorl %r8d, %r8d
.LmaxPossibleScorecopy:
    cmpl %r13d, %r8d
    jge .LmaxPossibleScorecopied
    movl (%r12,%r8,4), %eax
    movl %eax, (%rdi,%r8,4)
    incl %r8d
    jmp .LmaxPossibleScorecopy
.LmaxPossibleScorecopied:
    # heapsort
    movl %r13d, %r14d
    subl $2, %r14d
    sarl $1, %r14d
.LmaxPossibleScorebuild:
    testl %r14d, %r14d
    js .LmaxPossibleScorebd
    movl %r14d, %edi
    leal -1(%r13), %esi
    call sift_int
    decl %r14d
    jmp .LmaxPossibleScorebuild
.LmaxPossibleScorebd:
    movl %r13d, %r14d
    decl %r14d
.LmaxPossibleScoreext:
    testl %r14d, %r14d
    jle .LmaxPossibleScoresorted
    leaq mx_st(%rip), %rdi
    movslq %r14d, %rax
    movl (%rdi), %ecx
    movl (%rdi,%rax,4), %edx
    movl %edx, (%rdi)
    movl %ecx, (%rdi,%rax,4)
    decl %r14d
    xorl %edi, %edi
    movl %r14d, %esi
    call sift_int
    jmp .LmaxPossibleScoreext
.LmaxPossibleScoresorted:
    # hi = st[n-1] + d - st[0]
    leaq mx_st(%rip), %rdi
    movslq -4(%rdi,%r13,4), %rax
    movslq mx_d(%rip), %rcx
    addq %rcx, %rax
    movslq (%rdi), %rcx
    subq %rcx, %rax
    movq %rax, %r14  # hi
    xorl %r12d, %r12d  # lo
.LmaxPossibleScorebs:
    cmpq %r14, %r12
    jge .LmaxPossibleScoreans
    leaq (%r12,%r14,1), %r15
    incq %r15
    shrq $1, %r15  # mid = (lo+hi+1)/2
    movl %r15d, %edi
    call check_gap
    testl %eax, %eax
    jz .LmaxPossibleScorelower
    movq %r15, %r12
    jmp .LmaxPossibleScorebs
.LmaxPossibleScorelower:
    leaq -1(%r15), %r14
    jmp .LmaxPossibleScorebs
.LmaxPossibleScoreans:
    movl %r12d, %eax
    jmp .LmaxPossibleScoreout
.LmaxPossibleScorezero:
    xorl %eax, %eax
.LmaxPossibleScoreout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

