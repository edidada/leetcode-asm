# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3866. First Unique Even Element
    # int firstUniqueEven(int *nums, int numsSize)
    # 排序后统计每个值的出现次数，再按原数组顺序找第一个「值为偶数且频次为 1」的元素。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 8
ue_buf:
    .zero 100005 * 4
ue_val:
    .zero 100005 * 4
ue_freq:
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
    .globl firstUniqueEven
firstUniqueEven:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    leaq ue_buf(%rip), %r14
    xorl %ecx, %ecx
.LfirstUniqueEvencopy:
    cmpl %r13d, %ecx
    jge .LfirstUniqueEvensort
    movl (%r12,%rcx,4), %eax
    movl %eax, (%r14,%rcx,4)
    incl %ecx
    jmp .LfirstUniqueEvencopy
.LfirstUniqueEvensort:
    movq %r14, %rdi
    movl %r13d, %esi
    call sort_ints
    leaq ue_val(%rip), %r15
    leaq ue_freq(%rip), %rbx
    xorl %r8d, %r8d  # 块数
    xorl %ecx, %ecx
.LfirstUniqueEvenblock:
    cmpl %r13d, %ecx
    jge .LfirstUniqueEvenscan
    movl (%r14,%rcx,4), %edx
    xorl %r9d, %r9d
.LfirstUniqueEvencnt:
    cmpl %r13d, %ecx
    jge .LfirstUniqueEvenstore
    cmpl (%r14,%rcx,4), %edx
    jne .LfirstUniqueEvenstore
    incl %r9d
    incl %ecx
    jmp .LfirstUniqueEvencnt
.LfirstUniqueEvenstore:
    movslq %r8d, %rax
    movl %edx, (%r15,%rax,4)
    movl %r9d, (%rbx,%rax,4)
    incl %r8d
    jmp .LfirstUniqueEvenblock
.LfirstUniqueEvenscan:
    xorl %ecx, %ecx
.LfirstUniqueEveneach:
    cmpl %r13d, %ecx
    jge .LfirstUniqueEvennone
    movl (%r12,%rcx,4), %r9d
    testl $1, %r9d
    jnz .LfirstUniqueEvennext
    xorl %eax, %eax
    movl %r8d, %edx
    decl %edx
.LfirstUniqueEvenfind:
    cmpl %edx, %eax
    jg .LfirstUniqueEvennext
    movl %eax, %edi
    addl %edx, %edi
    shrl $1, %edi
    movslq %edi, %rdi
    movl (%r15,%rdi,4), %esi
    cmpl %r9d, %esi
    jl .LfirstUniqueEvenright
    jg .LfirstUniqueEvenleft
    cmpl $1, (%rbx,%rdi,4)
    je .LfirstUniqueEvenfound
    jmp .LfirstUniqueEvennext
.LfirstUniqueEvenright:
    leal 1(%rdi), %eax
    jmp .LfirstUniqueEvenfind
.LfirstUniqueEvenleft:
    leal -1(%rdi), %edx
    jmp .LfirstUniqueEvenfind
.LfirstUniqueEvennext:
    incl %ecx
    jmp .LfirstUniqueEveneach
.LfirstUniqueEvenfound:
    movl %r9d, %eax
    jmp .LfirstUniqueEvenout
.LfirstUniqueEvennone:
    movl $-1, %eax
.LfirstUniqueEvenout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

