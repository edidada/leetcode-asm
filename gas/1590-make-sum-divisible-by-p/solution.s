# LeetCode 1590. Make Sum Divisible by P
# int minSubarray(int *nums, int numsSize, int p)
# 记 total % p = rem。需要删除一个和模 p 等于 rem 的最短子数组。
# 用前缀和模 p，配合开放寻址哈希表记录每个余数最后出现的位置。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = p, 返回值 eax

    .text
    .globl  minSubarray
    .type   minSubarray, @function
minSubarray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp

    movq    %rdi, %r10              # nums
    movl    %esi, %r11d             # numsSize
    movl    %edx, %r12d             # p
    leaq    subarray_keys(%rip), %r13
    leaq    subarray_vals(%rip), %r14
    movl    $262143, %r15d          # mask = TABLE_SIZE - 1

    xorl    %eax, %eax
    movq    %r13, %rdi
    movl    $262144, %ecx
    cld
    rep stosl
    movq    %r14, %rdi
    movl    $262144, %ecx
    rep stosl

    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lms_total_loop:
    cmpl    %r11d, %ecx
    jge     .Lms_total_done
    movslq  (%r10,%rcx,4), %rdx
    addq    %rdx, %rax
    incl    %ecx
    jmp     .Lms_total_loop

.Lms_total_done:
    xorl    %edx, %edx
    divq    %r12
    testl   %edx, %edx
    jne     .Lms_nonzero
    xorl    %eax, %eax
    jmp     .Lms_epilogue

.Lms_nonzero:
    movl    %edx, %r9d              # rem

    # 前缀 0 出现在下标 -1，key = 0 + 1 = 1
    movl    $1, 4(%r13)
    movl    $-1, 4(%r14)

    xorl    %r8d, %r8d              # prefix
    xorl    %ebx, %ebx              # i
    movl    $0x7FFFFFFF, (%rsp)     # best

.Lms_loop:
    cmpl    %r11d, %ebx
    jge     .Lms_finish

    movl    %r8d, %eax
    movslq  (%r10,%rbx,4), %rdx
    addq    %rdx, %rax
    xorl    %edx, %edx
    divq    %r12
    movl    %edx, %r8d              # prefix = (prefix + nums[i]) % p

    # target = (prefix - rem + p) % p
    movl    %r8d, %eax
    subl    %r9d, %eax
    jns     .Lms_target_ok
    addl    %r12d, %eax
.Lms_target_ok:
    leal    1(%rax), %edx           # stored key = target + 1
    movl    %edx, %eax
    andl    %r15d, %eax

.Lms_probe:
    movl    (%r13,%rax,4), %ecx
    testl   %ecx, %ecx
    je      .Lms_insert_current
    cmpl    %edx, %ecx
    je      .Lms_found
    incl    %eax
    andl    %r15d, %eax
    jmp     .Lms_probe

.Lms_found:
    movl    (%r14,%rax,4), %ecx
    movl    %ebx, %esi
    subl    %ecx, %esi              # length = i - j
    cmpl    (%rsp), %esi
    jge     .Lms_insert_current
    movl    %esi, (%rsp)

.Lms_insert_current:
    # 把当前前缀 prefix 插入/更新到表中
    leal    1(%r8), %edx
    movl    %edx, %eax
    andl    %r15d, %eax
.Lms_probe_insert:
    movl    (%r13,%rax,4), %ecx
    testl   %ecx, %ecx
    je      .Lms_insert_slot
    cmpl    %edx, %ecx
    je      .Lms_update_slot
    incl    %eax
    andl    %r15d, %eax
    jmp     .Lms_probe_insert

.Lms_insert_slot:
    movl    %edx, (%r13,%rax,4)
.Lms_update_slot:
    movl    %ebx, (%r14,%rax,4)

.Lms_next:
    incl    %ebx
    jmp     .Lms_loop

.Lms_finish:
    movl    (%rsp), %eax
    cmpl    %r11d, %eax
    jl      .Lms_epilogue
    movl    $-1, %eax

.Lms_epilogue:
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   minSubarray, .-minSubarray

    .bss
    .align  4
subarray_keys:
    .zero   1048576
subarray_vals:
    .zero   1048576

    .section .note.GNU-stack,"",@progbits