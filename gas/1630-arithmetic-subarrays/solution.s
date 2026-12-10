# LeetCode 1630. Arithmetic Subarrays
# bool *checkArithmeticSubarrays(int *nums, int numsSize, int *l, int lSize,
#                                int *r, int rSize, int *returnSize)
# 对每个询问复制出 [l, r] 区间，插入排序后检查相邻差值是否都相等。
# 结果写入静态 bool 数组并返回。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = l, ecx = lSize,
#                     r8 = r, r9 = rSize, 8(%rsp) = returnSize

    .text
    .globl  checkArithmeticSubarrays
    .type   checkArithmeticSubarrays, @function
checkArithmeticSubarrays:
    movq    8(%rsp), %r11           # 第 7 个参数 returnSize

    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %r11, %r15
    movq    %rdi, %r12              # nums
    movq    %rdx, %r13              # l
    movq    %r8, %r14               # r
    movl    %ecx, %ebx              # lSize
    leaq    arith_tmp(%rip), %r10
    leaq    arith_res(%rip), %r9
    xorl    %ebp, %ebp              # 询问下标 q

.Lca_qloop:
    cmpl    %ebx, %ebp
    jge     .Lca_done

    movl    (%r13,%rbp,4), %eax     # a = l[q]
    movl    (%r14,%rbp,4), %ecx     # b = r[q]
    movl    %ecx, %edx
    subl    %eax, %edx
    incl    %edx                    # len = b - a + 1

    xorl    %esi, %esi
.Lca_copy:
    cmpl    %edx, %esi
    jge     .Lca_sort_start
    movl    %eax, %edi
    addl    %esi, %edi
    movl    (%r12,%rdi,4), %edi
    movl    %edi, (%r10,%rsi,4)
    incl    %esi
    jmp     .Lca_copy

.Lca_sort_start:
    movl    $1, %ecx
.Lca_outer:
    cmpl    %edx, %ecx
    jge     .Lca_check
    movl    (%r10,%rcx,4), %eax
    movq    %rcx, %rsi
    decq    %rsi
.Lca_inner:
    cmpq    $0, %rsi
    jl      .Lca_place
    movl    (%r10,%rsi,4), %edi
    cmpl    %eax, %edi
    jle     .Lca_place
    movl    %edi, 4(%r10,%rsi,4)
    decq    %rsi
    jmp     .Lca_inner
.Lca_place:
    movl    %eax, 4(%r10,%rsi,4)
    incl    %ecx
    jmp     .Lca_outer

.Lca_check:
    cmpl    $3, %edx
    jl      .Lca_true
    movl    4(%r10), %eax
    subl    (%r10), %eax            # 公差
    movl    $2, %ecx
.Lca_chk:
    cmpl    %edx, %ecx
    jge     .Lca_true
    movl    (%r10,%rcx,4), %esi
    movl    -4(%r10,%rcx,4), %edi
    subl    %edi, %esi
    cmpl    %eax, %esi
    jne     .Lca_false
    incl    %ecx
    jmp     .Lca_chk

.Lca_true:
    movb    $1, (%r9,%rbp)
    jmp     .Lca_nextq
.Lca_false:
    movb    $0, (%r9,%rbp)

.Lca_nextq:
    incl    %ebp
    jmp     .Lca_qloop

.Lca_done:
    movl    %ebx, (%r15)
    movq    %r9, %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   checkArithmeticSubarrays, .-checkArithmeticSubarrays

    .bss
    .align  4
arith_tmp:
    .zero   2048
arith_res:
    .zero   512

    .section .note.GNU-stack,"",@progbits