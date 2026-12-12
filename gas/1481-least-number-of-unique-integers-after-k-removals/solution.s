# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1481. Least Number of Unique Integers after K Removals
    # int findLeastNumOfUniqueInts(int *arr, int arrSize, int k)
    # 先排序统计每个值的出现次数，再按次数升序"整组删除"，剩下的不同值个数最少。
    #
    # System V AMD64 ABI: rdi = arr, esi = n, edx = k
    .bss
    .balign 8
lu_cnt:
    .zero 100005 * 4
    .text
    .globl findLeastNumOfUniqueInts
findLeastNumOfUniqueInts:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # arr
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    # 排序
    movq %r12, %rdi
    movslq %r13d, %rsi
    movl $4, %edx
    leaq cmp_int_asc(%rip), %rcx
    call qsort@PLT
    # 统计连续相同值形成频率数组
    leaq lu_cnt(%rip), %r15
    xorl %ebx, %ebx  # 不同值个数
    xorl %ecx, %ecx  # i
.LfindLeastNumOfUniqueIntscount:
    cmpl %r13d, %ecx
    jge .LfindLeastNumOfUniqueIntssortuniq
    movl (%r12,%rcx,4), %r8d  # 当前值
    movl %ecx, %edx  # j
.LfindLeastNumOfUniqueIntsrun:
    cmpl %r13d, %edx
    jge .LfindLeastNumOfUniqueIntsrunend
    movslq %edx, %rax
    cmpl %r8d, (%r12,%rax,4)
    jne .LfindLeastNumOfUniqueIntsrunend
    incl %edx
    jmp .LfindLeastNumOfUniqueIntsrun
.LfindLeastNumOfUniqueIntsrunend:
    movslq %ebx, %rax
    movl %edx, %eax
    subl %ecx, %eax
    movl %eax, (%r15,%rbx,4)
    incl %ebx
    movl %edx, %ecx
    jmp .LfindLeastNumOfUniqueIntscount
.LfindLeastNumOfUniqueIntssortuniq:
    movq %r15, %rdi
    movslq %ebx, %rsi
    movl $4, %edx
    leaq cmp_int_asc(%rip), %rcx
    call qsort@PLT
    xorl %ecx, %ecx
    movl %ebx, %ebp  # 剩余不同值个数
.LfindLeastNumOfUniqueIntsremove:
    cmpl %ebx, %ecx
    jge .LfindLeastNumOfUniqueIntsdone
    movslq %ecx, %rax
    movl (%r15,%rax,4), %r8d  # 该值的频率
    cmpl %r8d, %r14d
    jl .LfindLeastNumOfUniqueIntsdone
    subl %r8d, %r14d
    decl %ebp
    incl %ecx
    jmp .LfindLeastNumOfUniqueIntsremove
.LfindLeastNumOfUniqueIntsdone:
    movl %ebp, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # int cmp_int_asc(const int *a, const int *b)
cmp_int_asc:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp_int_ascless
    jg .Lcmp_int_ascgreater
    xorl %eax, %eax
    ret
.Lcmp_int_ascless:
    movl $-1, %eax
    ret
.Lcmp_int_ascgreater:
    movl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

