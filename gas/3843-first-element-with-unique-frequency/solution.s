# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3843. First Element with Unique Frequency
    # int firstUniqueFreq(int *nums, int numsSize)
    # 排序后统计每个值出现次数，再统计「频次」出现次数，
    # 最后从左到右找第一个其频次全局唯一的元素。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 8
fu_buf:
    .zero 100005 * 4
fu_val:
    .zero 100005 * 4
fu_freq:
    .zero 100005 * 4
fu_ff:
    .zero 100005 * 4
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
    .globl firstUniqueFreq
firstUniqueFreq:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    leaq fu_buf(%rip), %r14
    xorl %ecx, %ecx
.LfirstUniqueFreqcopy:
    cmpl %r13d, %ecx
    jge .LfirstUniqueFreqsort
    movl (%r12,%rcx,4), %eax
    movl %eax, (%r14,%rcx,4)
    incl %ecx
    jmp .LfirstUniqueFreqcopy
.LfirstUniqueFreqsort:
    movq %r14, %rdi
    movl %r13d, %esi
    call sort_ints
    # 分块统计
    leaq fu_val(%rip), %r15
    leaq fu_freq(%rip), %rbx
    xorl %r8d, %r8d  # 块数 m
    xorl %ecx, %ecx
.LfirstUniqueFreqblock:
    cmpl %r13d, %ecx
    jge .LfirstUniqueFreqff
    movl (%r14,%rcx,4), %edx  # 当前值
    xorl %r9d, %r9d  # 计数
.LfirstUniqueFreqcnt:
    cmpl %r13d, %ecx
    jge .LfirstUniqueFreqstore
    cmpl (%r14,%rcx,4), %edx
    jne .LfirstUniqueFreqstore
    incl %r9d
    incl %ecx
    jmp .LfirstUniqueFreqcnt
.LfirstUniqueFreqstore:
    movslq %r8d, %rax
    movl %edx, (%r15,%rax,4)
    movl %r9d, (%rbx,%rax,4)
    incl %r8d
    jmp .LfirstUniqueFreqblock
.LfirstUniqueFreqff:
    leaq fu_ff(%rip), %r11
    xorl %eax, %eax
.LfirstUniqueFreqffclr:
    cmpl %r13d, %eax
    jg .LfirstUniqueFreqffadd
    movl $0, (%r11,%rax,4)
    incl %eax
    jmp .LfirstUniqueFreqffclr
.LfirstUniqueFreqffadd:
    xorl %ecx, %ecx
.LfirstUniqueFreqffloop:
    cmpl %r8d, %ecx
    jge .LfirstUniqueFreqscan
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %rdx
    incl (%r11,%rdx,4)
    incl %ecx
    jmp .LfirstUniqueFreqffloop
.LfirstUniqueFreqscan:
    xorl %ecx, %ecx  # 从左到右
.LfirstUniqueFreqeach:
    cmpl %r13d, %ecx
    jge .LfirstUniqueFreqnone
    movl (%r12,%rcx,4), %r9d  # 值 v
    # 二分查找该值所在块
    xorl %eax, %eax
    movl %r8d, %edx
    decl %edx
.LfirstUniqueFreqfind:
    cmpl %edx, %eax
    jg .LfirstUniqueFreqnext
    movl %eax, %edi
    addl %edx, %edi
    shrl $1, %edi
    movslq %edi, %rdi
    movl (%r15,%rdi,4), %esi
    cmpl %r9d, %esi
    jl .LfirstUniqueFreqright
    jg .LfirstUniqueFreqleft
    movslq (%rbx,%rdi,4), %rsi
    cmpl $1, (%r11,%rsi,4)
    je .LfirstUniqueFreqfound
    jmp .LfirstUniqueFreqnext
.LfirstUniqueFreqright:
    leal 1(%rdi), %eax
    jmp .LfirstUniqueFreqfind
.LfirstUniqueFreqleft:
    leal -1(%rdi), %edx
    jmp .LfirstUniqueFreqfind
.LfirstUniqueFreqnext:
    incl %ecx
    jmp .LfirstUniqueFreqeach
.LfirstUniqueFreqfound:
    movl %r9d, %eax
    jmp .LfirstUniqueFreqout
.LfirstUniqueFreqnone:
    movl $-1, %eax
.LfirstUniqueFreqout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

