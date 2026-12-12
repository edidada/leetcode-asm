# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2681. Power of Heroes
    # int sumOfPower(int* nums, int numsSize)
    #
    # 升序排序后逐个把元素当作子集最大值：res += x*x*(p+x)，p = 2p + x，全程取模 1e9+7。
    .bss
b2681:
    .zero 100005 * 4
    .text
    .globl sumOfPower
sumOfPower:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d
    leaq b2681(%rip), %rbx
    xorl %ecx, %ecx
.LsumOfPowercp:
    cmpl %r12d, %ecx
    jge .LsumOfPowercpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LsumOfPowercp
.LsumOfPowercpd:
    movq %rbx, %rdi
    movl %r12d, %esi
    call sort_i32
    movq $1000000007, %r13
    xorq %r14, %r14  # res
    xorq %r15, %r15  # p
    xorl %ecx, %ecx
.LsumOfPowerl:
    cmpl %r12d, %ecx
    jge .LsumOfPowerld
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r8d
    movq %r8, %r8
    # x*x % MOD
    movq %r8, %rax
    imulq %r8, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %r9
    # (p + x) % MOD
    movq %r15, %rax
    addq %r8, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %r10
    # res = (res + x^2 * (p+x)) % MOD
    movq %r9, %rax
    imulq %r10, %rax
    xorl %edx, %edx
    divq %r13
    addq %rdx, %r14
    movq %r14, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %r14
    # p = (2p + x) % MOD
    movq %r15, %rax
    addq %rax, %rax
    addq %r8, %rax
    xorl %edx, %edx
    divq %r13
    movq %rdx, %r15
    incl %ecx
    jmp .LsumOfPowerl
.LsumOfPowerld:
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- 内部排序：int32 升序（堆排序），rdi = 数组，esi = 长度 ----
sort_i32:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %r12d, %r13d
    sarl $1, %r13d
.Lsort_i32build:
    decl %r13d
    js .Lsort_i32bd
    movl %r13d, %r14d
    movl %r12d, %r15d
    call .Lsort_i32sift
    jmp .Lsort_i32build
.Lsort_i32bd:
    movl %r12d, %r13d
    decl %r13d
.Lsort_i32sort:
    cmpl $0, %r13d
    jle .Lsort_i32done
    movslq %r13d, %rax
    movl (%rbx), %ecx
    movl (%rbx,%rax,4), %edx
    movl %edx, (%rbx)
    movl %ecx, (%rbx,%rax,4)
    movl $0, %r14d
    movl %r13d, %r15d
    call .Lsort_i32sift
    decl %r13d
    jmp .Lsort_i32sort
.Lsort_i32done:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.Lsort_i32sift:
    movl %r14d, %eax
    addl %eax, %eax
    incl %eax
    cmpl %r15d, %eax
    jge .Lsort_i32sret
    movl %eax, %r8d
    leal 1(%rax), %ecx
    cmpl %r15d, %ecx
    jge .Lsort_i32noc
    movslq %eax, %rdx
    movl (%rbx,%rdx,4), %r9d
    movslq %ecx, %rdx
    movl (%rbx,%rdx,4), %r10d
    cmpl %r9d, %r10d
    jle .Lsort_i32noc
    movl %ecx, %r8d
.Lsort_i32noc:
    movslq %r14d, %rdx
    movl (%rbx,%rdx,4), %r9d
    movslq %r8d, %rdx
    movl (%rbx,%rdx,4), %r10d
    cmpl %r9d, %r10d
    jle .Lsort_i32sret
    movslq %r14d, %rdx
    movl (%rbx,%rdx,4), %ecx
    movl %r10d, (%rbx,%rdx,4)
    movslq %r8d, %rdx
    movl %ecx, (%rbx,%rdx,4)
    movl %r8d, %r14d
    jmp .Lsort_i32sift
.Lsort_i32sret:
    ret
    .section .note.GNU-stack,"",@progbits

