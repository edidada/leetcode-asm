# LeetCode 2126. Destroying Asteroids
# bool asteroidsDestroyed(int mass, int *asteroids, int asteroidsSize)
# 升序排序后依次吸收；若当前质量小于下一颗小行星则失败。
# 累加后的质量可能超过 32 位，内部使用 64 位。
#
# System V AMD64 ABI: edi = mass, rsi = asteroids, edx = asteroidsSize

    .text
    .globl  asteroidsDestroyed
    .type   asteroidsDestroyed, @function
asteroidsDestroyed:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movl    %edi, %r12d             # mass
    movl    %edx, %r13d             # n
    movq    %rsi, %rbx              # asteroids

    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Lheap_sort

    xorl    %ecx, %ecx
.Lad_loop:
    cmpl    %r13d, %ecx
    jge     .Lad_true
    movslq  (%rbx,%rcx,4), %rax
    cmpq    %rax, %r12
    jl      .Lad_false
    addq    %rax, %r12
    incl    %ecx
    jmp     .Lad_loop
.Lad_true:
    movl    $1, %eax
    jmp     .Lad_ret
.Lad_false:
    xorl    %eax, %eax
.Lad_ret:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   asteroidsDestroyed, .-asteroidsDestroyed

# void heap_sort(int *a, int n)  — 升序堆排序
.Lheap_sort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    movl    %esi, %r13d

    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx
.Lhs_build:
    testl   %ebx, %ebx
    js      .Lhs_build_done
    movq    %r12, %rdi
    movl    %ebx, %esi
    movl    %r13d, %edx
    call    .Lsift_down
    decl    %ebx
    jmp     .Lhs_build
.Lhs_build_done:
    movl    %r13d, %ebx
    decl    %ebx
.Lhs_extract:
    testl   %ebx, %ebx
    jle     .Lhs_done
    movl    (%r12), %eax
    movl    (%r12,%rbx,4), %ecx
    movl    %ecx, (%r12)
    movl    %eax, (%r12,%rbx,4)
    movq    %r12, %rdi
    xorl    %esi, %esi
    movl    %ebx, %edx
    call    .Lsift_down
    decl    %ebx
    jmp     .Lhs_extract
.Lhs_done:
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

# void sift_down(int *a, int root, int end)  — end 为开区间
.Lsift_down:
    movl    %esi, %ecx
.Lsd_loop:
    leal    1(%rcx,%rcx), %r8d
    cmpl    %edx, %r8d
    jge     .Lsd_done
    leal    1(%r8), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movl    (%rdi,%r8,4), %eax
    movl    (%rdi,%r9,4), %r10d
    cmpl    %r10d, %eax
    jge     .Lsd_no_right
    movl    %r9d, %r8d
.Lsd_no_right:
    movl    (%rdi,%rcx,4), %eax
    movl    (%rdi,%r8,4), %r10d
    cmpl    %r10d, %eax
    jge     .Lsd_done
    movl    %r10d, (%rdi,%rcx,4)
    movl    %eax, (%rdi,%r8,4)
    movl    %r8d, %ecx
    jmp     .Lsd_loop
.Lsd_done:
    ret

    .section .note.GNU-stack,"",@progbits