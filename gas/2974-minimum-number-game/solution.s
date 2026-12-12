# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2974. Minimum Number Game
    # int* numberGame(int* nums, int numsSize, int* returnSize)
    #
    .bss
    .balign 4
ng9:
    .zero 8192 * 4
    .text
    .globl numberGame
numberGame:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %esi, %r12d
    movq %rdx, %rbx
    leaq ng9(%rip), %r13
    xorl %ecx, %ecx
.LnumberGamecp:
    cmpl %r12d, %ecx
    jge .LnumberGamecpd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    movl %edx, (%r13,%rax,4)
    incl %ecx
    jmp .LnumberGamecp
.LnumberGamecpd:
    movq %r13, %rdi
    movl %r12d, %esi
    call sort_i32
    xorl %ecx, %ecx
.LnumberGamesw:
    leal 1(%ecx), %edx
    cmpl %r12d, %edx
    jge .LnumberGameswd
    movslq %ecx, %rax
    movslq %edx, %rdx
    movl (%r13,%rax,4), %esi
    movl (%r13,%rdx,4), %edi
    movl %edi, (%r13,%rax,4)
    movl %esi, (%r13,%rdx,4)
    addl $2, %ecx
    jmp .LnumberGamesw
.LnumberGameswd:
    movl %r12d, (%rbx)
    movq %r13, %rax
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

