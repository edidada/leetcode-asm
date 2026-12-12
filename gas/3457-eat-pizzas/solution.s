# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3457. Eat Pizzas!
    # long long maxWeight(int *pizzas, int pizzasSize)
    # Sort ascending.  There are n/4 days; ceil(days/2) odd days take the
    # largest available pizza, and the remaining even days take the second
    # largest of the next group of four.
    #
    # System V AMD64 ABI: rdi = pizzas, esi = pizzasSize, return value rax
    .bss
    .balign 4
ep_buf:
    .zero 200005 * 4
    .text
    .globl maxWeight
maxWeight:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r14d  # n
    leaq ep_buf(%rip), %r12
    xorl %ecx, %ecx
.LmaxWeightcopy:
    cmpl %r14d, %ecx
    jge .LmaxWeightcopied
    movl (%rdi,%rcx,4), %eax
    movl %eax, (%r12,%rcx,4)
    incl %ecx
    jmp .LmaxWeightcopy
.LmaxWeightcopied:
    movq %r12, %rdi
    movl %r14d, %esi
    call sort_ints
    movl %r14d, %r13d
    shrl $2, %r13d  # days
    movl %r13d, %ebx
    incl %ebx
    shrl $1, %ebx  # odd days
    movl %r13d, %ecx
    shrl $1, %ecx  # even days
    xorq %r9, %r9  # total weight
    xorl %edx, %edx  # t
.LmaxWeightodd_loop:
    cmpl %ebx, %edx
    jge .LmaxWeighteven_setup
    movl %r14d, %eax
    decl %eax
    subl %edx, %eax  # n - 1 - t
    movslq %eax, %rax
    movslq (%r12,%rax,4), %r11
    addq %r11, %r9
    incl %edx
    jmp .LmaxWeightodd_loop
.LmaxWeighteven_setup:
    movl %r14d, %eax
    subl %ebx, %eax
    subl $2, %eax  # n - odd - 2
    movl %eax, %r10d
    xorl %edx, %edx
.LmaxWeighteven_loop:
    cmpl %ecx, %edx
    jge .LmaxWeightdone
    movslq %r10d, %rax
    movslq (%r12,%rax,4), %r11
    addq %r11, %r9
    subl $2, %r10d
    incl %edx
    jmp .LmaxWeighteven_loop
.LmaxWeightdone:
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ascending heapsort for 32-bit integers
    # rdi = array, esi = n
sort_ints:
    pushq %rbx
    movl %esi, %ebx
    cmpl $2, %ebx
    jl .Lsort_intssort_done
    movl %ebx, %r8d
    shrl $1, %r8d
    decl %r8d
.Lsort_intsbuild:
    cmpl $0, %r8d
    jl .Lsort_intsextract_init
    movl %r8d, %esi
    leal -1(%rbx), %edx
    call sift_int
    decl %r8d
    jmp .Lsort_intsbuild
.Lsort_intsextract_init:
    decl %ebx
.Lsort_intsextract:
    cmpl $0, %ebx
    jle .Lsort_intssort_done
    movl (%rdi), %eax
    movl (%rdi,%rbx,4), %ecx
    movl %ecx, (%rdi)
    movl %eax, (%rdi,%rbx,4)
    xorl %esi, %esi
    movl %ebx, %edx
    decl %edx
    call sift_int
    decl %ebx
    jmp .Lsort_intsextract
.Lsort_intssort_done:
    popq %rbx
    ret
    # rdi = array, esi = root, edx = end (inclusive)
sift_int:
    pushq %r8
    pushq %r9
    pushq %r10
    pushq %r11
    movl %esi, %r8d
.Lsift_intsift_loop:
    leal 1(,%r8d,2), %r9d
    cmpl %edx, %r9d
    jg .Lsift_intsift_done
    movl %r9d, %r10d
    leal 1(%r9d), %r11d
    cmpl %edx, %r11d
    jg .Lsift_intchild_chosen
    movl (%rdi,%r10,4), %eax
    cmpl %eax, (%rdi,%r11,4)
    jle .Lsift_intchild_chosen
    movl %r11d, %r10d
.Lsift_intchild_chosen:
    movl (%rdi,%r8,4), %eax
    cmpl (%rdi,%r10,4), %eax
    jge .Lsift_intsift_done
    movl (%rdi,%r8,4), %eax
    movl (%rdi,%r10,4), %ecx
    movl %ecx, (%rdi,%r8,4)
    movl %eax, (%rdi,%r10,4)
    movl %r10d, %r8d
    jmp .Lsift_intsift_loop
.Lsift_intsift_done:
    popq %r11
    popq %r10
    popq %r9
    popq %r8
    ret
    .section .note.GNU-stack,"",@progbits

