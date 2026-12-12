# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2895. Minimum Processing Time
    # int minProcessingTime(int* processorTime, int processorTimeSize, int* tasks, int tasksSize)
    #
    .bss
    .balign 4
p9a:
    .zero 64 * 4
t9a:
    .zero 8192 * 4
    .text
    .globl minProcessingTime
minProcessingTime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdx, %rbx  # tasks
    movl %esi, %r12d  # pSize
    movl %ecx, %r13d  # tasksSize
    leaq p9a(%rip), %r14
    xorl %ecx, %ecx
.LminProcessingTimec1:
    cmpl %r12d, %ecx
    jge .LminProcessingTimec1d
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%r14,%rax,4)
    incl %ecx
    jmp .LminProcessingTimec1
.LminProcessingTimec1d:
    leaq t9a(%rip), %r15
    xorl %ecx, %ecx
.LminProcessingTimec2:
    cmpl %r13d, %ecx
    jge .LminProcessingTimec2d
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movl %edx, (%r15,%rax,4)
    incl %ecx
    jmp .LminProcessingTimec2
.LminProcessingTimec2d:
    leaq p9a(%rip), %rdi
    movl %r12d, %esi
    call sort_i32
    leaq t9a(%rip), %rdi
    movl %r13d, %esi
    call sort_i32
    xorl %eax, %eax  # best
    xorl %ecx, %ecx
.LminProcessingTimel:
    cmpl %r12d, %ecx
    jge .LminProcessingTimeld
    movslq %ecx, %rdx
    movl (%r14,%rdx,4), %r8d
    movl %ecx, %r9d
    shll $2, %r9d
    movl %r13d, %r10d
    decl %r10d
    subl %r9d, %r10d
    movslq %r10d, %r10
    addl (%r15,%r10,4), %r8d
    cmpl %eax, %r8d
    jle .LminProcessingTimenx
    movl %r8d, %eax
.LminProcessingTimenx:
    incl %ecx
    jmp .LminProcessingTimel
.LminProcessingTimeld:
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

