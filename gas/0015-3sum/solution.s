# LeetCode 15. 3Sum
# int **threeSum(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)
#
# 拷贝到 .bss 后插入排序，再固定 i、用双指针夹逼；i / l / r 三处都跳过重复值。
# 结果三元组写进静态缓冲 ts_buf，out[i] 直接指向缓冲内 3 个 int，cols[i] = 3。
#
# System V AMD64 ABI: rdi = nums, esi = n, rdx = returnSize, rcx = returnColumnSizes

    .set MAXN, 3000
    .set MAXRES, 4096

    .bss
    .align 8
.Lts_a:
    .zero 12000
.Lts_buf:
    .zero 49152
.Lts_out:
    .zero 32768
.Lts_cols:
    .zero 16384
.Lts_cnt:
    .zero 4

    .text
    .globl threeSum
    .type threeSum, @function
threeSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movq    %rdx, %r14              # returnSize
    movq    %rcx, %r15              # returnColumnSizes
    movl    $0, .Lts_cnt(%rip)

    leaq    .Lts_a(%rip), %rbx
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
    movl    $1, %ecx                # 插入排序
.Lis_i:
    cmpl    %r13d, %ecx
    jge     .Lis_done
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %edx     # key
    movl    %ecx, %r8d
    decl    %r8d
.Lis_j:
    testl   %r8d, %r8d
    js      .Lis_put
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %r9d
    cmpl    %edx, %r9d
    jle     .Lis_put
    movl    %r9d, 4(%rbx,%rax,4)
    decl    %r8d
    jmp     .Lis_j
.Lis_put:
    movslq  %r8d, %rax
    movl    %edx, 4(%rbx,%rax,4)
    incl    %ecx
    jmp     .Lis_i
.Lis_done:

    xorl    %r8d, %r8d              # i
.Li_loop:
    movl    %r13d, %eax
    subl    $2, %eax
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
    incl    %r9d                    # l
    movl    %r13d, %r10d
    decl    %r10d                   # r
.Llr:
    cmpl    %r10d, %r9d
    jge     .Li_next
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %edx
    movslq  %r9d, %rcx
    addl    (%rbx,%rcx,4), %edx
    movslq  %r10d, %r11
    addl    (%rbx,%r11,4), %edx
    testl   %edx, %edx
    jl      .Linc_l
    jg      .Ldec_r

.Lemit:
    movl    .Lts_cnt(%rip), %eax
    movl    %eax, %edx
    addl    %edx, %edx
    addl    %eax, %edx              # 3 * idx
    leaq    .Lts_buf(%rip), %rcx
    movslq  %edx, %rdx
    leaq    (%rcx,%rdx,4), %rcx
    movslq  %r8d, %rax
    movl    (%rbx,%rax,4), %r11d
    movl    %r11d, (%rcx)
    movslq  %r9d, %rax
    movl    (%rbx,%rax,4), %r11d
    movl    %r11d, 4(%rcx)
    movslq  %r10d, %rax
    movl    (%rbx,%rax,4), %r11d
    movl    %r11d, 8(%rcx)
    movl    .Lts_cnt(%rip), %eax
    leaq    .Lts_out(%rip), %rdx
    movslq  %eax, %r11
    movq    %rcx, (%rdx,%r11,8)
    leaq    .Lts_cols(%rip), %rdx
    movl    $3, (%rdx,%r11,4)
    incl    %eax
    movl    %eax, .Lts_cnt(%rip)

    incl    %r9d
    decl    %r10d
.Lsk_l:
    cmpl    %r10d, %r9d
    jge     .Li_next
    movslq  %r9d, %rax
    movl    (%rbx,%rax,4), %edx
    cmpl    -4(%rbx,%rax,4), %edx
    jne     .Lsk_r
    incl    %r9d
    jmp     .Lsk_l
.Lsk_r:
    movslq  %r10d, %rax
    movl    (%rbx,%rax,4), %edx
    cmpl    4(%rbx,%rax,4), %edx
    jne     .Llr
    decl    %r10d
    jmp     .Lsk_r

.Linc_l:
    incl    %r9d
    jmp     .Llr
.Ldec_r:
    decl    %r10d
    jmp     .Llr
.Li_next:
    incl    %r8d
    jmp     .Li_loop

.Ldone:
    movl    .Lts_cnt(%rip), %eax
    movl    %eax, (%r14)
    leaq    .Lts_cols(%rip), %rax
    movq    %rax, (%r15)
    leaq    .Lts_out(%rip), %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size threeSum, .-threeSum

    .section .note.GNU-stack,"",@progbits
