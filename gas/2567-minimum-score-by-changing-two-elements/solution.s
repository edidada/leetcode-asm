# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2567. Minimum Score by Changing Two Elements
    # int minimizeSum(int* nums, int numsSize)
    #
    # 排序后最优解只可能是三种：改掉最大的两个、改掉最小的两个、或各改一个。
    .bss
b2567:
    .zero 100005 * 4
    .text
    .globl minimizeSum
minimizeSum:
    pushq %rbx
    pushq %r12
    movl %esi, %r12d
    leaq b2567(%rip), %rbx
    xorl %ecx, %ecx
.LminimizeSumcp:
    cmpl %r12d, %ecx
    jge .LminimizeSumcpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LminimizeSumcp
.LminimizeSumcpd:
    movq %rbx, %rdi
    movl %r12d, %esi
    call sort_i32
    # a[n-1]-a[2], a[n-2]-a[1], a[n-3]-a[0]
    movslq %r12d, %rax
    movl -4(%rbx,%rax,4), %r8d  # a[n-1]
    subl 8(%rbx), %r8d  # -a[2]
    movl -8(%rbx,%rax,4), %r9d  # a[n-2]
    subl 4(%rbx), %r9d  # -a[1]
    movl -12(%rbx,%rax,4), %r10d  # a[n-3]
    subl (%rbx), %r10d  # -a[0]
    movl %r8d, %eax
    cmpl %eax, %r9d
    jge .LminimizeSumm1
    movl %r9d, %eax
.LminimizeSumm1:
    cmpl %eax, %r10d
    jge .LminimizeSumm2
    movl %r10d, %eax
.LminimizeSumm2:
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

