# LeetCode 2611. Mice and Cheese
# int miceAndCheese(int *reward1, int reward1Size, int *reward2, int reward2Size, int k)
# 先假设全部选 reward2，再把 k 个差值 reward1[i]-reward2[i] 最大的改成 reward1。
#
# System V AMD64 ABI: rdi = reward1, esi = reward1Size,
#                     rdx = reward2, ecx = reward2Size, r8d = k

    .text
    .globl  miceAndCheese
    .type   miceAndCheese, @function
miceAndCheese:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # reward1
    movq    %rdx, %r13              # reward2
    movl    %esi, %r14d             # n
    movl    %r8d, %r15d             # k

    leaq    mc_diff(%rip), %rbx
    xorl    %ebp, %ebp              # 答案（先累加 reward2）
    xorl    %ecx, %ecx
.Lmc_build:
    cmpl    %r14d, %ecx
    jge     .Lmc_sort
    movl    (%r12,%rcx,4), %eax
    subl    (%r13,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    movslq  (%r13,%rcx,4), %rax
    addq    %rax, %rbp
    incl    %ecx
    jmp     .Lmc_build

.Lmc_sort:
    movq    %rbx, %rdi
    movl    %r14d, %esi
    call    .Lmc_heap_sort

    # 加上最大的 k 个差值（排序后位于末尾）
    movl    %r14d, %eax
    subl    %r15d, %eax
    movl    %eax, %ecx
.Lmc_add_top:
    cmpl    %r14d, %ecx
    jge     .Lmc_done
    movslq  (%rbx,%rcx,4), %rax
    addq    %rax, %rbp
    incl    %ecx
    jmp     .Lmc_add_top

.Lmc_done:
    movq    %rbp, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   miceAndCheese, .-miceAndCheese

# void mc_heap_sort(int *a, int n) —— 升序堆排序
.Lmc_heap_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %r12d, %ecx
    shrl    $1, %ecx
    decl    %ecx
.Lmc_build_heap:
    cmpl    $0, %ecx
    jl      .Lmc_build_done
    movl    %ecx, %r14d
    movq    %rbx, %rdi
    movl    %ecx, %esi
    movl    %r12d, %edx
    call    .Lmc_sift
    movl    %r14d, %ecx
    decl    %ecx
    jmp     .Lmc_build_heap
.Lmc_build_done:
    movl    %r12d, %r13d
    decl    %r13d
.Lmc_extract:
    cmpl    $0, %r13d
    jle     .Lmc_sort_done
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lmc_sift
    decl    %r13d
    jmp     .Lmc_extract
.Lmc_sort_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# void mc_sift(int *a, int start, int end)，end 为开区间
.Lmc_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lmc_sift_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lmc_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lmc_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lmc_no_right
    movl    %r9d, %ecx
.Lmc_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lmc_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lmc_sift_loop
.Lmc_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  8
mc_diff:
    .zero   400004

    .section .note.GNU-stack,"",@progbits