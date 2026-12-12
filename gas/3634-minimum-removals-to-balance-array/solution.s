# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3634. Minimum Removals to Balance Array
    # int minRemoval(int* nums, int numsSize, int k)
    #
    .bss
    .balign 4
rb_v:
    .zero 100005 * 4
    .text
    .globl minRemoval
minRemoval:
    pushq %rbx
    pushq %r12
    pushq %r13
    leaq rb_v(%rip), %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    xorl %ecx, %ecx
.LminRemovalcp:
    cmpl %r12d, %ecx
    jge .LminRemovalcpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LminRemovalcp
.LminRemovalcpd:
    movq %rbx, %rdi
    movl %r12d, %esi
    call sort_i32
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    xorl %ecx, %ecx
.LminRemovall:
    cmpl %r12d, %ecx
    jge .LminRemovalld
    movslq %ecx, %rdx
    movslq (%rbx,%rdx,4), %rax
    movq %rax, %r10
.LminRemovalw:
    movslq %r8d, %rdx
    movslq (%rbx,%rdx,4), %r11
    movslq %r13d, %rdx
    imulq %rdx, %r11
    cmpq %r11, %r10
    jle .LminRemovalwd
    incl %r8d
    jmp .LminRemovalw
.LminRemovalwd:
    movl %ecx, %eax
    subl %r8d, %eax
    incl %eax
    cmpl %r9d, %eax
    jle .LminRemovaln
    movl %eax, %r9d
.LminRemovaln:
    incl %ecx
    jmp .LminRemovall
.LminRemovalld:
    movl %r12d, %eax
    subl %r9d, %eax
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

