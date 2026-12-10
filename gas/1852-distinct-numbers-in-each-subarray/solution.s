# LeetCode 1852. Distinct Numbers in Each Subarray
# int *distinctNumbers(int *nums, int numsSize, int k, int *returnSize)
# 固定长度 k 的滑动窗口 + 手写哈希表维护每个值在窗口内的出现次数，
# 同时记录不同值个数。返回静态数组。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

    .text
    .globl  distinctNumbers
    .type   distinctNumbers, @function
distinctNumbers:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp
    movq    %rcx, (%rsp)            # returnSize
    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movl    %edx, %r14d             # k

    leaq    hash_used(%rip), %rdi
    xorl    %eax, %eax
.Ldn_zero:
    movb    $0, (%rdi,%rax)
    incl    %eax
    cmpl    $262144, %eax
    jl      .Ldn_zero

    xorl    %ebx, %ebx              # i
    xorl    %ebp, %ebp              # 输出数量
    xorl    %r15d, %r15d            # 当前窗口不同值个数
.Ldn_loop:
    cmpl    %r13d, %ebx
    jge     .Ldn_done

    # 加入 nums[i]
    movl    (%r12,%rbx,4), %edi
    call    .Lhash_slot
    leaq    hash_cnt(%rip), %r10
    movl    (%r10,%rax,4), %ecx
    testl   %ecx, %ecx
    jnz     .Ldn_no_new
    incl    %r15d
.Ldn_no_new:
    incl    %ecx
    movl    %ecx, (%r10,%rax,4)

    # 若窗口超过 k，移除 nums[i-k]
    cmpl    %r14d, %ebx
    jl      .Ldn_window
    movl    %ebx, %ecx
    subl    %r14d, %ecx
    movl    (%r12,%rcx,4), %edi
    call    .Lhash_slot
    leaq    hash_cnt(%rip), %r10
    movl    (%r10,%rax,4), %ecx
    decl    %ecx
    movl    %ecx, (%r10,%rax,4)
    testl   %ecx, %ecx
    jnz     .Ldn_window
    decl    %r15d

.Ldn_window:
    movl    %r14d, %eax
    decl    %eax
    cmpl    %eax, %ebx
    jl      .Ldn_next
    leaq    distinct_ans(%rip), %r10
    movl    %r15d, (%r10,%rbp,4)
    incl    %ebp

.Ldn_next:
    incl    %ebx
    jmp     .Ldn_loop

.Ldn_done:
    movq    (%rsp), %rcx
    movl    %ebp, (%rcx)
    leaq    distinct_ans(%rip), %rax
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   distinctNumbers, .-distinctNumbers

# int hash_slot(int value)  返回 value 对应的槽位（必要时创建）
.Lhash_slot:
    movl    %edi, %eax
    movl    $0x9E3779B1, %ecx
    imull   %ecx, %eax
    shrl    $14, %eax
    leaq    hash_used(%rip), %r8
    leaq    hash_keys(%rip), %r9
    leaq    hash_cnt(%rip), %r10
.Lhs_probe:
    cmpb    $0, (%r8,%rax)
    je      .Lhs_new
    cmpl    %edi, (%r9,%rax,4)
    je      .Lhs_done
    incl    %eax
    andl    $262143, %eax
    jmp     .Lhs_probe
.Lhs_new:
    movb    $1, (%r8,%rax)
    movl    %edi, (%r9,%rax,4)
    movl    $0, (%r10,%rax,4)
.Lhs_done:
    ret

    .bss
    .align  4
distinct_ans:
    .zero   400000
    .align  4
hash_keys:
    .zero   1048576
hash_cnt:
    .zero   1048576
    .align  1
hash_used:
    .zero   262144

    .section .note.GNU-stack,"",@progbits