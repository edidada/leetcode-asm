# LeetCode 2208. Minimum Operations to Halve Array Sum
# int halveArray(int *nums, int numsSize)
# 每次把最大的数减半。为了完全避免浮点，所有数都放大 2^32 倍存成 64 位，
# 总和用 128 位（高/低两半）维护，目标为原始总和的一半。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  halveArray
    .type   halveArray, @function
halveArray:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    leaq    ha_heap(%rip), %rbx
    movl    %esi, %r12d             # n

    # 求原始总和 S
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lha_sum:
    cmpl    %r12d, %ecx
    jge     .Lha_sum_done
    movslq  (%rdi,%rcx,4), %rdx
    addq    %rdx, %rax
    incl    %ecx
    jmp     .Lha_sum

.Lha_sum_done:
    # total = S << 32：r14 = 低 64 位，r15 = 高 64 位
    movq    %rax, %r14
    shlq    $32, %r14
    movq    %rax, %r15
    shrq    $32, %r15
    # target = S << 31：rbp = 低 64 位，(%rsp) = 高 64 位
    movq    %rax, %rbp
    shlq    $31, %rbp
    movq    %rax, %rdx
    shrq    $33, %rdx
    movq    %rdx, (%rsp)

    # 复制并按 2^32 缩放
    xorl    %ecx, %ecx
.Lha_copy:
    cmpl    %r12d, %ecx
    jge     .Lha_copied
    movslq  (%rdi,%rcx,4), %rax
    shlq    $32, %rax
    movq    %rax, (%rbx,%rcx,8)
    incl    %ecx
    jmp     .Lha_copy

.Lha_copied:
    # 建大顶堆
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lha_build:
    testl   %r13d, %r13d
    js      .Lha_built
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lmax_sift
    decl    %r13d
    jmp     .Lha_build

.Lha_built:
    xorl    %r13d, %r13d            # 操作次数
.Lha_loop:
    # total <= target ?
    cmpq    (%rsp), %r15
    jb      .Lha_done
    ja      .Lha_step
    cmpq    %rbp, %r14
    jbe     .Lha_done

.Lha_step:
    movq    (%rbx), %rax
    shrq    $1, %rax                # 减半
    subq    %rax, %r14
    sbbq    $0, %r15
    movq    %rax, (%rbx)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r12d, %edx
    call    .Lmax_sift
    incl    %r13d
    jmp     .Lha_loop

.Lha_done:
    movl    %r13d, %eax
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   halveArray, .-halveArray

# void max_sift(qword *a, int start, int end)：64 位大顶堆下沉，end 开区间
.Lmax_sift:
    movl    %esi, %eax
    movq    (%rdi,%rax,8), %r8
.Lms_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lms_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lms_no_right
    movq    (%rdi,%rcx,8), %r10
    cmpq    %r10, (%rdi,%r9,8)
    jbe     .Lms_no_right
    movl    %r9d, %ecx
.Lms_no_right:
    movq    (%rdi,%rcx,8), %r9
    cmpq    %r9, %r8
    jae     .Lms_place
    movq    %r9, (%rdi,%rax,8)
    movl    %ecx, %eax
    jmp     .Lms_loop
.Lms_place:
    movq    %r8, (%rdi,%rax,8)
    ret

    .bss
    .align  8
ha_heap:
    .zero   800008

    .section .note.GNU-stack,"",@progbits