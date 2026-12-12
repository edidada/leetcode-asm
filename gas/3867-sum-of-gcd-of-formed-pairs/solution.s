# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3867. Sum of GCD of Formed Pairs
    # long long gcdSum(int *nums, int numsSize)
    # 先算 prefixGcd[i] = gcd(nums[i], maxPrefix)，再升序排序，
    # 之后每次取最小的与最大的配对求 gcd 并累加。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 8
gs_buf:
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
    # gcd(edi, esi) -> eax
gcd32:
    pushq %rbx
    movl %edi, %eax
    movl %esi, %ebx
.Lgcd32gl:
    testl %ebx, %ebx
    jz .Lgcd32gd
    xorl %edx, %edx
    divl %ebx
    movl %ebx, %eax
    movl %edx, %ebx
    jmp .Lgcd32gl
.Lgcd32gd:
    popq %rbx
    ret
    .globl gcdSum
gcdSum:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    leaq gs_buf(%rip), %r14
    movl $2147483648, %r8d  # 前缀最大值
    xorl %ecx, %ecx
.LgcdSumbuild:
    cmpl %r13d, %ecx
    jge .LgcdSumsort
    movl (%r12,%rcx,4), %eax
    cmpl %r8d, %eax
    jle .LgcdSumkeep
    movl %eax, %r8d
.LgcdSumkeep:
    movl %eax, %edi
    movl %r8d, %esi
    pushq %rcx
    pushq %r8
    call gcd32
    popq %r8
    popq %rcx
    movslq %ecx, %rdx
    movl %eax, (%r14,%rdx,4)
    incl %ecx
    jmp .LgcdSumbuild
.LgcdSumsort:
    movq %r14, %rdi
    movl %r13d, %esi
    call sort_ints
    xorq %r15, %r15  # 答案
    xorl %ecx, %ecx  # 左
    movl %r13d, %edx
    decl %edx  # 右
.LgcdSumpair:
    cmpl %edx, %ecx
    jge .LgcdSumdone
    movslq %ecx, %rax
    movl (%r14,%rax,4), %edi
    movslq %edx, %rax
    movl (%r14,%rax,4), %esi
    pushq %rcx
    pushq %rdx
    call gcd32
    popq %rdx
    popq %rcx
    movslq %eax, %rax
    addq %rax, %r15
    incl %ecx
    decl %edx
    jmp .LgcdSumpair
.LgcdSumdone:
    movq %r15, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

