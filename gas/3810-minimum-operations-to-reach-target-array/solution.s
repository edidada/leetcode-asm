# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3810. Minimum Operations to Reach Target Array
    # int minOperations(int *nums, int numsSize, int *target, int targetSize)
    # 每次操作可以选定一个值 x，把所有 x 段同时改成 target；
    # 因此答案就是「nums[i] != target[i] 的位置上 nums[i] 的不同取值个数」。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = target, ecx = targetSize
    .bss
    .balign 8
mo_buf:
    .zero 100005 * 4
    .text
    # 堆下沉：rdi = 数组, r9d = 起点, r10d = 堆大小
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
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # n
    leaq mo_buf(%rip), %r13
    xorl %r14d, %r14d  # 不匹配个数
    xorl %ecx, %ecx
.LminOperationscollect:
    cmpl %r12d, %ecx
    jge .LminOperationssort
    movl (%rdi,%rcx,4), %eax
    cmpl (%rdx,%rcx,4), %eax
    je .LminOperationscnext
    movl %eax, (%r13,%r14,4)
    incl %r14d
.LminOperationscnext:
    incl %ecx
    jmp .LminOperationscollect
.LminOperationssort:
    movq %r13, %rdi
    movl %r14d, %esi
    call sort_ints
    xorl %r8d, %r8d  # 不同值计数
    xorl %ecx, %ecx
.LminOperationsblock:
    cmpl %r14d, %ecx
    jge .LminOperationsdone
    incl %r8d
    movl (%r13,%rcx,4), %eax
.LminOperationsskip:
    incl %ecx
    cmpl %r14d, %ecx
    jge .LminOperationsblock
    cmpl (%r13,%rcx,4), %eax
    je .LminOperationsskip
    jmp .LminOperationsblock
.LminOperationsdone:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

