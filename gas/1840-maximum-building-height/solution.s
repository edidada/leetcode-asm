# LeetCode 1840. Maximum Building Height
# int maxBuilding(int n, int **restrictions, int restrictionsSize,
#                 int *restrictionsColSize)
# 加入 (1,0) 和 (n,n-1) 两个哨兵，按位置排序；先从左到右、再从右到左
# 用相邻位置高度差不超过 1 的约束收紧上界，最后在相邻限制之间求峰值。
#
# System V AMD64 ABI: edi = n, rsi = restrictions,
#                     edx = restrictionsSize, rcx = restrictionsColSize

    .text
    .globl  maxBuilding
    .type   maxBuilding, @function
maxBuilding:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r14d             # n
    movq    %rsi, %r12              # restrictions
    movl    %edx, %r13d             # restrictionsSize
    leaq    building_keys(%rip), %r15

    movabsq $0x100000000, %rax
    movq    %rax, (%r15)            # (1, 0)

    xorl    %ecx, %ecx
.Lmb_build:
    cmpl    %r13d, %ecx
    jge     .Lmb_sentinel
    movq    (%r12,%rcx,8), %rax
    movl    (%rax), %edx            # id
    movl    4(%rax), %esi           # height
    movq    %rdx, %rax
    shlq    $32, %rax
    orq     %rsi, %rax
    movq    %rax, 8(%r15,%rcx,8)
    incl    %ecx
    jmp     .Lmb_build

.Lmb_sentinel:
    movl    %r14d, %eax
    shlq    $32, %rax
    movl    %r14d, %edx
    decl    %edx
    orq     %rdx, %rax
    movl    %r13d, %ecx
    movq    %rax, 8(%r15,%rcx,8)    # (n, n-1)

    movl    %r13d, %ebp
    addl    $2, %ebp                # 总条数
    movq    %r15, %rdi
    movl    %ebp, %esi
    call    .Lheap_sort_i64

    # 去重：同一位置只保留高度最小的那条
    movq    %r15, %r10
    xorl    %r8d, %r8d
    xorl    %r9d, %r9d
.Lmb_dedup:
    cmpl    %ebp, %r8d
    jge     .Lmb_dedup_done
    movq    (%r10,%r8,8), %rax
    testl   %r9d, %r9d
    jz      .Lmb_keep
    movq    -8(%r10,%r9,8), %rdx
    shrq    $32, %rdx
    movq    %rax, %rcx
    shrq    $32, %rcx
    cmpq    %rdx, %rcx
    je      .Lmb_skip
.Lmb_keep:
    movq    %rax, (%r10,%r9,8)
    incl    %r9d
.Lmb_skip:
    incl    %r8d
    jmp     .Lmb_dedup
.Lmb_dedup_done:
    movl    %r9d, %ebp

    # 从左到右收紧
    movl    $1, %r8d
.Lmb_left:
    cmpl    %ebp, %r8d
    jge     .Lmb_left_done
    movq    (%r10,%r8,8), %rax
    movq    -8(%r10,%r8,8), %rdx
    movq    %rax, %rcx
    shrq    $32, %rcx               # id_cur
    movq    %rdx, %r9
    shrq    $32, %r9                # id_prev
    subq    %r9, %rcx               # d
    movl    %edx, %r9d              # h_prev
    addq    %rcx, %r9               # 允许的最大高度
    movl    %eax, %ecx              # h_cur
    cmpq    %r9, %rcx
    jle     .Lmb_left_next
    shrq    $32, %rax
    shlq    $32, %rax
    orq     %r9, %rax
    movq    %rax, (%r10,%r8,8)
.Lmb_left_next:
    incl    %r8d
    jmp     .Lmb_left
.Lmb_left_done:

    # 从右到左收紧
    movl    %ebp, %r8d
    subl    $2, %r8d
.Lmb_right:
    testl   %r8d, %r8d
    js      .Lmb_right_done
    movq    (%r10,%r8,8), %rax
    movq    8(%r10,%r8,8), %rdx
    movq    %rdx, %rcx
    shrq    $32, %rcx               # id_next
    movq    %rax, %r9
    shrq    $32, %r9                # id_cur
    subq    %r9, %rcx               # d
    movl    %edx, %r9d              # h_next
    addq    %rcx, %r9
    movl    %eax, %ecx              # h_cur
    cmpq    %r9, %rcx
    jle     .Lmb_right_next
    shrq    $32, %rax
    shlq    $32, %rax
    orq     %r9, %rax
    movq    %rax, (%r10,%r8,8)
.Lmb_right_next:
    decl    %r8d
    jmp     .Lmb_right
.Lmb_right_done:

    # 统计答案
    xorl    %r11d, %r11d            # best
    xorl    %r8d, %r8d
.Lmb_ans:
    cmpl    %ebp, %r8d
    jge     .Lmb_ans_done
    movq    (%r10,%r8,8), %rax
    movl    %eax, %ecx
    cmpl    %r11d, %ecx
    jle     .Lmb_cand
    movl    %ecx, %r11d
.Lmb_cand:
    movl    %r8d, %edx
    incl    %edx
    cmpl    %ebp, %edx
    jge     .Lmb_ans_next
    movq    8(%r10,%r8,8), %rdx
    movq    %rdx, %rbx
    shrq    $32, %rbx               # id_next
    movq    %rax, %rcx
    shrq    $32, %rcx               # id_cur
    subq    %rcx, %rbx              # d
    movl    %eax, %ecx              # h_cur
    addq    %rbx, %rcx
    movl    %edx, %ebx              # h_next
    addq    %rbx, %rcx
    shrq    $1, %rcx                # 两限制之间的峰值
    cmpl    %r11d, %ecx
    jle     .Lmb_ans_next
    movl    %ecx, %r11d
.Lmb_ans_next:
    incl    %r8d
    jmp     .Lmb_ans
.Lmb_ans_done:
    movl    %r11d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxBuilding, .-maxBuilding

# void heap_sort_i64(long *a, int n)
.Lheap_sort_i64:
    cmpl    $2, %esi
    jl      .Lhs_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lhs_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift_down_i64
    decl    %r13d
    jns     .Lhs_build
    movl    %r12d, %r13d
    decl    %r13d
.Lhs_extract:
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down_i64
    decl    %r13d
    jnz     .Lhs_extract
    popq    %r13
    popq    %r12
    popq    %rbx
.Lhs_ret:
    ret

# void sift_down_i64(long *a, int start, int end)
.Lsift_down_i64:
    movl    %esi, %eax
    movq    (%rdi,%rax,8), %r8
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movq    (%rdi,%rcx,8), %r10
    movq    (%rdi,%r9,8), %r11
    cmpq    %r10, %r11
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movq    (%rdi,%rcx,8), %r9
    cmpq    %r9, %r8
    jge     .Lsd_place
    movq    %r9, (%rdi,%rax,8)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movq    %r8, (%rdi,%rax,8)
    ret

    .bss
    .align  8
building_keys:
    .zero   800016

    .section .note.GNU-stack,"",@progbits