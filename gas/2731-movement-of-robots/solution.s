# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2731. Movement of Robots
    # int sumDistance(int* nums, int numsSize, char* s, int d)
    #
    # 相撞等价于互相穿过：位置为 nums[i] ± d。排序后 Σ (2i + 1 - n) * pos[i]，取模 1e9+7。
    .bss
p2731:
    .zero 100005 * 4
    .text
    .globl sumDistance
sumDistance:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13  # s
    movl %ecx, %r14d  # d
    leaq p2731(%rip), %r15
    xorl %ecx, %ecx
.LsumDistancecp:
    cmpl %r12d, %ecx
    jge .LsumDistancecpd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    cmpb $82, (%r13,%rax,1)  # 'R'
    jne .LsumDistanceleft
    addl %r14d, %edx
    jmp .LsumDistanceput
.LsumDistanceleft:
    subl %r14d, %edx
.LsumDistanceput:
    movl %edx, (%r15,%rax,4)
    incl %ecx
    jmp .LsumDistancecp
.LsumDistancecpd:
    movq %r15, %rdi
    movl %r12d, %esi
    call sort_i32
    movq $1000000007, %r8
    xorq %r9, %r9  # ans
    xorl %ecx, %ecx
.LsumDistancesm:
    cmpl %r12d, %ecx
    jge .LsumDistancesmd
    movl %ecx, %eax
    addl %eax, %eax
    incl %eax
    subl %r12d, %eax
    movslq %eax, %rax
    movslq %ecx, %rdx
    movl (%r15,%rdx,4), %r10d
    movslq %r10d, %r10
    imulq %r10, %rax
    cqo 
    idivq %r8
    addq %rdx, %r9
    movq %r9, %rax
    cqo 
    idivq %r8
    movq %rdx, %r9
    incl %ecx
    jmp .LsumDistancesm
.LsumDistancesmd:
    testq %r9, %r9
    jge .LsumDistancepos
    addq %r8, %r9
.LsumDistancepos:
    movl %r9d, %eax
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

