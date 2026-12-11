# LeetCode 2389. Longest Subsequence With Limited Sum
# int *answerQueries(int *nums, int numsSize, int *queries, int queriesSize,
#                    int *returnSize)
# nums 升序排序后做前缀和，每个查询在前缀和上二分出不超过查询值的最大长度。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries,
#                     ecx = queriesSize, r8 = returnSize

    .text
    .globl  answerQueries
    .type   answerQueries, @function
answerQueries:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movq    %rdx, %r13
    movl    %ecx, %r14d
    movq    %r8, %r15
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsort_int
    leaq    aq_pref(%rip), %rbp
    movq    $0, (%rbp)
    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Laq_build:
    cmpl    %r12d, %ecx
    jge     .Laq_build_done
    movslq  (%rbx,%rcx,4), %rdx
    addq    %rdx, %rax
    incl    %ecx
    movq    %rax, (%rbp,%rcx,8)
    jmp     .Laq_build
.Laq_build_done:
    movl    %r14d, (%r15)
    leaq    aq_res(%rip), %r8
    xorl    %ecx, %ecx
.Laq_qloop:
    cmpl    %r14d, %ecx
    jge     .Laq_done
    movslq  (%r13,%rcx,4), %rdx
    xorl    %eax, %eax
    movl    %r12d, %r9d
    incl    %r9d
.Laq_bs:
    cmpl    %r9d, %eax
    jge     .Laq_bs_done
    movl    %eax, %r10d
    addl    %r9d, %r10d
    sarl    $1, %r10d
    cmpq    %rdx, (%rbp,%r10,8)
    jle     .Laq_go_right
    movl    %r10d, %r9d
    jmp     .Laq_bs
.Laq_go_right:
    movl    %r10d, %eax
    incl    %eax
    jmp     .Laq_bs
.Laq_bs_done:
    decl    %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Laq_qloop
.Laq_done:
    movq    %r8, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   answerQueries, .-answerQueries

# 插入排序（升序）：rdi = 数组, esi = 长度
.Lsort_int:
    movl    $1, %ecx
.Lsi_outer:
    cmpl    %esi, %ecx
    jge     .Lsi_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi_inner:
    cmpl    $0, %edx
    jl      .Lsi_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi_inner
.Lsi_place:
    movl    %edx, %r9d
    incl    %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi_outer
.Lsi_done:
    ret

    .bss
    .align  8
aq_pref:
    .zero   800016
aq_res:
    .zero   400008

    .section .note.GNU-stack,"",@progbits