# LeetCode 39. Combination Sum
# int **combinationSum(int *candidates, int candidatesSize, int target,
#                      int *returnSize, int **returnColumnSizes)
#
# 回溯 DFS(start, rem, depth)：从 start 开始枚举候选数（可重复选同一个），
# rem 归零时把当前路径拷进静态缓冲 cs_buf 并记列宽。候选数互不相同，无需去重。
#
# System V AMD64 ABI: rdi = candidates, esi = n, edx = target,
#                    rcx = returnSize, r8 = returnColumnSizes

    .set MAXRES, 1024
    .set MAXDEP, 24

    .bss
    .align 8
.Lcs_cand:
    .zero 256
.Lcs_n:
    .zero 4
.Lcs_cnt:
    .zero 4
.Lcs_path:
    .zero 96
.Lcs_buf:
    .zero 98304
.Lcs_out:
    .zero 8192
.Lcs_cols:
    .zero 4096

    .text
# cs_rec(edi = start, esi = rem, edx = depth)
.Lcs_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # start
    movl    %esi, %r13d             # rem
    movl    %edx, %r14d             # depth

    testl   %r13d, %r13d
    jnz     .Lrecurse

    movl    .Lcs_cnt(%rip), %eax
    imull   $MAXDEP, %eax, %edx
    leaq    .Lcs_buf(%rip), %rbx
    movslq  %edx, %rdx
    leaq    (%rbx,%rdx,4), %rbx
    leaq    .Lcs_path(%rip), %r15
    xorl    %ecx, %ecx
.Lcp:
    cmpl    %r14d, %ecx
    jge     .Lcp_done
    movl    (%r15,%rcx,4), %edx
    movl    %edx, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lcp
.Lcp_done:
    movl    .Lcs_cnt(%rip), %eax
    leaq    .Lcs_out(%rip), %rdx
    movslq  %eax, %rcx
    movq    %rbx, (%rdx,%rcx,8)
    leaq    .Lcs_cols(%rip), %rdx
    movl    %r14d, (%rdx,%rcx,4)
    incl    %eax
    movl    %eax, .Lcs_cnt(%rip)
    jmp     .Ldone

.Lrecurse:
    movl    %r12d, %r15d            # i
.Li_loop:
    cmpl    .Lcs_n(%rip), %r15d
    jge     .Ldone
    leaq    .Lcs_cand(%rip), %rax
    movslq  %r15d, %rcx
    movl    (%rax,%rcx,4), %ebx
    cmpl    %r13d, %ebx
    jg      .Li_next                # 候选数比剩余值大，跳过
    movslq  %r14d, %rax
    leaq    .Lcs_path(%rip), %rcx
    movl    %ebx, (%rcx,%rax,4)
    movl    %r15d, %edi
    movl    %r13d, %esi
    subl    %ebx, %esi
    movl    %r14d, %edx
    incl    %edx
    call    .Lcs_rec
.Li_next:
    incl    %r15d
    jmp     .Li_loop

.Ldone:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl combinationSum
    .type combinationSum, @function
combinationSum:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12              # candidates
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # target
    movq    %rcx, %r15              # returnSize
    movq    %r8, (%rsp)             # returnColumnSizes

    movl    %r13d, .Lcs_n(%rip)
    movl    $0, .Lcs_cnt(%rip)
    leaq    .Lcs_cand(%rip), %rbx
    xorl    %ecx, %ecx
.Lcopy:
    cmpl    %r13d, %ecx
    jge     .Lcopy_done
    movslq  %ecx, %rax
    movl    (%r12,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lcopy
.Lcopy_done:
    xorl    %edi, %edi
    movl    %r14d, %esi
    xorl    %edx, %edx
    call    .Lcs_rec

    movl    .Lcs_cnt(%rip), %eax
    movl    %eax, (%r15)
    movq    (%rsp), %rcx
    leaq    .Lcs_cols(%rip), %rax
    movq    %rax, (%rcx)
    leaq    .Lcs_out(%rip), %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size combinationSum, .-combinationSum

    .section .note.GNU-stack,"",@progbits


