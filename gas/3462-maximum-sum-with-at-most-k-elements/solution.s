# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3462. Maximum Sum With at Most K Elements
    # long long maxSum(int **grid, int gridSize, int *gridColSize,
    #                  int *limits, int limitsSize, int k)
    # Sort every row ascending, keep its largest limits[i] values, then take
    # the k largest values from the collected candidates.
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
    #                      rcx = limits, r8d = limitsSize, r9d = k
    .bss
    .balign 4
ms_vals:
    .zero 250005 * 4
ms_row:
    .zero 505 * 4
ms_k:
    .zero 1 * 4
    .text
    .globl maxSum
maxSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # rows
    movq %rdx, %r14  # gridColSize
    movq %rcx, %r15  # limits
    movl %r9d, ms_k(%rip)
    xorl %ebp, %ebp  # number of collected values
    xorl %ebx, %ebx  # row index
.LmaxSumrow_loop:
    cmpl %r13d, %ebx
    jge .LmaxSumrows_done
    movl (%r14), %ecx  # m
    movq (%r12,%rbx,8), %rdi
    leaq ms_row(%rip), %rsi
    xorl %edx, %edx
.LmaxSumcopy_row:
    cmpl %ecx, %edx
    jge .LmaxSumrow_copied
    movl (%rdi,%rdx,4), %eax
    movl %eax, (%rsi,%rdx,4)
    incl %edx
    jmp .LmaxSumcopy_row
.LmaxSumrow_copied:
    leaq ms_row(%rip), %rdi
    movl %ecx, %esi
    call sort_ints
    movl (%r15,%rbx,4), %edx  # limit
    movl (%r14), %ecx  # m
    cmpl %ecx, %edx
    jle .LmaxSumlimit_ok
    movl %ecx, %edx
.LmaxSumlimit_ok:
    movl %ecx, %eax
    subl %edx, %eax  # first of the largest limit values
    leaq ms_row(%rip), %rsi
    leaq ms_vals(%rip), %rdi
.LmaxSumappend_loop:
    cmpl %ecx, %eax
    jge .LmaxSumappend_done
    movslq %eax, %r10
    movl (%rsi,%r10,4), %r11d
    movl %r11d, (%rdi,%rbp,4)
    incl %ebp
    incl %eax
    jmp .LmaxSumappend_loop
.LmaxSumappend_done:
    incl %ebx
    jmp .LmaxSumrow_loop
.LmaxSumrows_done:
    leaq ms_vals(%rip), %rdi
    movl %ebp, %esi
    call sort_ints
    movl ms_k(%rip), %ecx
    cmpl %ebp, %ecx
    jle .LmaxSumk_ok
    movl %ebp, %ecx
.LmaxSumk_ok:
    xorq %r8, %r8  # total
    movl %ebp, %eax
    subl %ecx, %eax
    movslq %eax, %r9
    leaq ms_vals(%rip), %rdi
.LmaxSumsum_loop:
    cmpl %ebp, %r9d
    jge .LmaxSumsum_done
    movslq (%rdi,%r9,4), %rax
    addq %rax, %r8
    incl %r9d
    jmp .LmaxSumsum_loop
.LmaxSumsum_done:
    movq %r8, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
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

