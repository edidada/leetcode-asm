# LeetCode 2279. Maximum Bags With Full Capacity
# int maximumBags(int *capacity, int capacitySize, int *rocks,
#                 int rocksSize, int additionalRocks)
# 每个袋子还缺 capacity[i] - rocks[i] 块石头。
# 把缺口排序，从小到大尽量补充，能补满的袋子数就是答案。
#
# System V AMD64 ABI: rdi = capacity, esi = capacitySize, rdx = rocks,
#                     ecx = rocksSize, r8d = additionalRocks

    .text
    .globl  maximumBags
    .type   maximumBags, @function
maximumBags:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # capacity
    movq    %rdx, %r13              # rocks
    movl    %esi, %r14d             # n
    movl    %r8d, %r15d             # additionalRocks
    leaq    bags_deficit(%rip), %rbx

    xorl    %ecx, %ecx
.Lmb_copy:
    cmpl    %r14d, %ecx
    jge     .Lmb_sort
    movl    (%r12,%rcx,4), %eax
    subl    (%r13,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmb_copy

.Lmb_sort:
    movq    %rbx, %rdi
    movl    %r14d, %esi
    call    .Lbags_sort

    xorl    %eax, %eax              # 已补满的袋子数
    xorl    %ecx, %ecx
.Lmb_fill:
    cmpl    %r14d, %ecx
    jge     .Lmb_done
    movl    (%rbx,%rcx,4), %edx
    cmpl    %r15d, %edx
    jg      .Lmb_done               # 后面的缺口只会更大
    subl    %edx, %r15d
    incl    %eax
    incl    %ecx
    jmp     .Lmb_fill

.Lmb_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumBags, .-maximumBags

# bags_sort(int *a, int n) —— 原地堆排序（升序）
.Lbags_sort:
    cmpl    $2, %esi
    jl      .Lbs_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lbs_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lbags_sift
    decl    %r13d
    jns     .Lbs_build

    movl    %r12d, %r13d
    decl    %r13d
.Lbs_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lbags_sift
    decl    %r13d
    jnz     .Lbs_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lbs_ret:
    ret

# bags_sift(int *a, int start, int end)，end 为开区间
.Lbags_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lbsi_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lbsi_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lbsi_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lbsi_no_right
    movl    %r9d, %ecx
.Lbsi_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lbsi_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lbsi_loop
.Lbsi_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
bags_deficit:
    .zero   400000

    .section .note.GNU-stack,"",@progbits