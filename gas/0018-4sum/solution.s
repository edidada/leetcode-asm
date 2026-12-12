# LeetCode 18. 4Sum
# int **fourSum(int *nums, int numsSize, int target, int *returnSize, int **returnColumnSizes)
#
# 拷贝后插入排序，双重循环固定 i / j，再用 k / l 双指针夹逼；四处都跳过重复值。
# 四数和用 64 位累加。结果写进静态缓冲 fs_buf，out[idx] 指向缓冲内 4 个 int。
#
# System V AMD64 ABI: rdi = nums, esi = n, edx = target,
#                    rcx = returnSize, r8 = returnColumnSizes

    .bss
    .align 8
.Lfs_a:
    .zero 800
.Lfs_buf:
    .zero 32768
.Lfs_out:
    .zero 16384
.Lfs_cols:
    .zero 8192
.Lfs_cnt:
    .zero 4

    .text
    .globl fourSum
    .type fourSum, @function
fourSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movslq  %edx, %r14              # target
    movq    %rcx, %r15              # returnSize
    movq    %r8, (%rsp)             # returnColumnSizes
    movl    $0, .Lfs_cnt(%rip)

    leaq    .Lfs_a(%rip), %rbx
    xorl    %ecx, %ecx
.Lcp:
    cmpl    %r13d, %ecx
    jge     .Lcp_done
    movslq  %ecx, %rax
    movl    (%r12,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lcp
.Lcp_done:
    movl    $1, %ecx
.Lis_i:
    cmpl    %r13d, %ecx
    jge     .Lis_done
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %ecx, %r10d
    decl    %r10d
.Lis_j:
    testl   %r10d, %r10d
    js      .Lis_put
    movslq  %r10d, %rax
    movl    (%rbx,%rax,4), %r11d
    cmpl    %edx, %r11d
    jle     .Lis_put
    movl    %r11d, 4(%rbx,%rax,4)
    decl    %r10d
    jmp     .Lis_j
.Lis_put:
    movslq  %r10d, %rax
    movl    %edx, 4(%rbx,%rax,4)
    incl    %ecx
    jmp     .Lis_i
.Lis_done:

    xorl    %r8d, %r8d              # i
.Li_loop:
    movl    %r13d, %eax
    subl    $3, %eax
    cmpl    %eax, %r8d
    jge     .Ldone
    testl   %r8d, %r8d
    jz      .Li_go
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %edx
    cmpl    -4(%rbx,%rax,4), %edx
    je      .Li_next
.Li_go:
    movl    %r8d, %r9d
    incl    %r9d                    # j
.Lj_loop:
    movl    %r13d, %eax
    subl    $2, %eax
    cmpl    %eax, %r9d
    jge     .Li_next
    movl    %r8d, %eax
    incl    %eax
    cmpl    %eax, %r9d
    je      .Lj_go
    movslq  %r9d, %rax
    movl    (%rbx,%rax,4), %edx
    cmpl    -4(%rbx,%rax,4), %edx
    je      .Lj_next
.Lj_go:
    movl    %r9d, %r10d
    incl    %r10d                   # k
    movl    %r13d, %r11d
    decl    %r11d                   # l
.Lkl:
    cmpl    %r11d, %r10d
    jge     .Lj_next
    movslq  %r8d, %rax
    movslq  %r9d, %rcx
    movslq  %r10d, %rdx
    movslq  %r11d, %rsi
    movslq  (%rbx,%rax,4), %rax
    movslq  (%rbx,%rcx,4), %rcx
    addq    %rcx, %rax
    movslq  (%rbx,%rdx,4), %rdx
    addq    %rdx, %rax
    movslq  (%rbx,%rsi,4), %rsi
    addq    %rsi, %rax
    cmpq    %r14, %rax
    jl      .Linc_k
    jg      .Ldec_l

.Lemit:
    movl    .Lfs_cnt(%rip), %eax
    movl    %eax, %edx
    shll    $2, %edx                # 4 * idx
    leaq    .Lfs_buf(%rip), %rcx
    movslq  %edx, %rdx
    leaq    (%rcx,%rdx,4), %rcx
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %edx, (%rcx)
    movslq  %r9d, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %edx, 4(%rcx)
    movslq  %r10d, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %edx, 8(%rcx)
    movslq  %r11d, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %edx, 12(%rcx)
    movl    .Lfs_cnt(%rip), %eax
    leaq    .Lfs_out(%rip), %rdx
    movslq  %eax, %rsi
    movq    %rcx, (%rdx,%rsi,8)
    leaq    .Lfs_cols(%rip), %rdx
    movl    $4, (%rdx,%rsi,4)
    incl    %eax
    movl    %eax, .Lfs_cnt(%rip)

    incl    %r10d
    decl    %r11d
.Lsk_k:
    cmpl    %r11d, %r10d
    jge     .Lj_next
    movslq  %r10d, %rax
    movl    (%rbx,%rax,4), %edx
    cmpl    -4(%rbx,%rax,4), %edx
    jne     .Lsk_l
    incl    %r10d
    jmp     .Lsk_k
.Lsk_l:
    movslq  %r11d, %rax
    movl    (%rbx,%rax,4), %edx
    cmpl    4(%rbx,%rax,4), %edx
    jne     .Lkl
    decl    %r11d
    jmp     .Lsk_l

.Linc_k:
    incl    %r10d
    jmp     .Lkl
.Ldec_l:
    decl    %r11d
    jmp     .Lkl
.Lj_next:
    incl    %r9d
    jmp     .Lj_loop
.Li_next:
    incl    %r8d
    jmp     .Li_loop

.Ldone:
    movl    .Lfs_cnt(%rip), %eax
    movl    %eax, (%r15)
    movq    (%rsp), %rcx
    leaq    .Lfs_cols(%rip), %rax
    movq    %rax, (%rcx)
    leaq    .Lfs_out(%rip), %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size fourSum, .-fourSum

    .section .note.GNU-stack,"",@progbits
