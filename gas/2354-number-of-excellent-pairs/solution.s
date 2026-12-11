# LeetCode 2354. Number of Excellent Pairs
# long long countExcellentPairs(int *nums, int numsSize, int k)
# 关键恒等式：popcount(a & b) + popcount(a | b) = popcount(a) + popcount(b)。
# 数对只取决于取值集合，先排序去重，再按 popcount 统计频次。
# 最后枚举两个 popcount 值 i、j，若 i + j >= k 则累加 freq[i] * freq[j]。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 rax

    .text
    .globl  countExcellentPairs
    .type   countExcellentPairs, @function
countExcellentPairs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edx, %r12d             # k
    leaq    cep_buf(%rip), %r15
    xorl    %ecx, %ecx
.Lcep_copy:
    cmpl    %esi, %ecx
    jge     .Lcep_copy_done
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lcep_copy
.Lcep_copy_done:
    movl    %esi, %r13d             # n
    movq    %r15, %rdi
    xorl    %esi, %esi
    leal    -1(%r13), %edx
    call    .Lsort_int

    leaq    cep_freq(%rip), %r14
    xorl    %ecx, %ecx
.Lcep_zero:
    cmpl    $32, %ecx
    jge     .Lcep_zero_done
    movl    $0, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lcep_zero
.Lcep_zero_done:
    xorl    %ecx, %ecx
    movl    $-1, %ebx               # previous unique value
.Lcep_uniq:
    cmpl    %r13d, %ecx
    jge     .Lcep_count
    movl    (%r15,%rcx,4), %eax
    cmpl    %ebx, %eax
    je      .Lcep_unext
    movl    %eax, %ebx
    xorl    %edx, %edx              # popcount
.Lcep_pc:
    testl   %eax, %eax
    jz      .Lcep_pcd
    movl    %eax, %r8d
    decl    %eax
    andl    %r8d, %eax
    incl    %edx
    jmp     .Lcep_pc
.Lcep_pcd:
    incl    (%r14,%rdx,4)
.Lcep_unext:
    incl    %ecx
    jmp     .Lcep_uniq
.Lcep_count:
    xorl    %ebx, %ebx              # 64 位答案
    xorl    %r8d, %r8d              # i
.Lcep_outer:
    cmpl    $32, %r8d
    jge     .Lcep_done
    movl    (%r14,%r8,4), %r9d
    testl   %r9d, %r9d
    jz      .Lcep_onext
    movl    %r12d, %r10d
    subl    %r8d, %r10d             # j 必须 >= k - i
    jns     .Lcep_jok
    xorl    %r10d, %r10d
.Lcep_jok:
    movl    %r10d, %r11d
.Lcep_inner:
    cmpl    $32, %r11d
    jge     .Lcep_onext
    movl    (%r14,%r11,4), %edx
    movl    %r9d, %eax
    imulq   %rdx, %rax
    addq    %rax, %rbx
    incl    %r11d
    jmp     .Lcep_inner
.Lcep_onext:
    incl    %r8d
    jmp     .Lcep_outer
.Lcep_done:
    movq    %rbx, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countExcellentPairs, .-countExcellentPairs

# void sort_int(int *arr, int lo, int hi)
# 原地快速排序（Hoare 划分，取中间元素作为枢轴）。
.Lsort_int:
    cmpl    %edx, %esi
    jge     .Lsi_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %esi, %r12d
    movl    %edx, %r13d
    movl    %esi, %eax
    addl    %edx, %eax
    sarl    $1, %eax
    movl    (%rdi,%rax,4), %r14d
    movl    %esi, %ebx
    movl    %edx, %r8d
.Lsi_part:
    cmpl    %r8d, %ebx
    jg      .Lsi_split
.Lsi_l1:
    cmpl    %r14d, (%rdi,%rbx,4)
    jge     .Lsi_l2
    incl    %ebx
    jmp     .Lsi_l1
.Lsi_l2:
    cmpl    %r14d, (%rdi,%r8,4)
    jle     .Lsi_l3
    decl    %r8d
    jmp     .Lsi_l2
.Lsi_l3:
    cmpl    %r8d, %ebx
    jg      .Lsi_split
    movl    (%rdi,%rbx,4), %eax
    movl    (%rdi,%r8,4), %ecx
    movl    %ecx, (%rdi,%rbx,4)
    movl    %eax, (%rdi,%r8,4)
    incl    %ebx
    decl    %r8d
    jmp     .Lsi_part
.Lsi_split:
    movl    %r8d, %r15d
    cmpl    %r15d, %r12d
    jge     .Lsi_no_left
    movl    %r12d, %esi
    movl    %r15d, %edx
    call    .Lsort_int
.Lsi_no_left:
    cmpl    %r13d, %ebx
    jge     .Lsi_fin
    movl    %ebx, %esi
    movl    %r13d, %edx
    call    .Lsort_int
.Lsi_fin:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
.Lsi_ret:
    ret

    .bss
    .align  4
cep_buf:
    .zero   400000                  # 去重前的副本
cep_freq:
    .zero   128

    .section .note.GNU-stack,"",@progbits