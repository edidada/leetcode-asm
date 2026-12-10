# LeetCode 1300. Sum of Mutated Array Closest to Target
# int findBestValue(int *arr, int arrSize, int target)
# 对候选值 value 二分查找：sum(min(arr[i], value)) 随 value 单调不减。
# 找到最小的使和 >= target 的 value，再与 value-1 比较绝对差，取更优者。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = target

    .text
    .globl  findBestValue
    .type   findBestValue, @function
findBestValue:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp

    movq    %rdi, %rbx              # arr
    movl    %esi, %r12d             # arrSize
    movl    %edx, %r13d             # target

    xorl    %r15d, %r15d            # 最大值
    xorl    %ecx, %ecx
.Lfb_max_loop:
    cmpl    %r12d, %ecx
    jge     .Lfb_max_done
    movl    (%rbx,%rcx,4), %eax
    cmpl    %r15d, %eax
    jle     .Lfb_max_next
    movl    %eax, %r15d
.Lfb_max_next:
    incl    %ecx
    jmp     .Lfb_max_loop

.Lfb_max_done:
    xorl    %r14d, %r14d            # lo = 0, hi = r15d

.Lfb_bs:
    cmpl    %r15d, %r14d
    jge     .Lfb_bs_done
    movl    %r14d, %eax
    addl    %r15d, %eax
    shrl    $1, %eax                # mid
    movl    %eax, (%rsp)

    movq    %rbx, %rdi
    movl    %r12d, %esi
    movl    %eax, %edx
    call    .Lsum_capped
    cmpq    %r13, %rax
    jl      .Lfb_go_up
    movl    (%rsp), %r15d           # hi = mid
    jmp     .Lfb_bs

.Lfb_go_up:
    movl    (%rsp), %r14d           # lo = mid + 1
    incl    %r14d
    jmp     .Lfb_bs

.Lfb_bs_done:
    # 候选 value = r14d
    movq    %rbx, %rdi
    movl    %r12d, %esi
    movl    %r14d, %edx
    call    .Lsum_capped
    movq    %rax, %rcx
    subq    %r13, %rcx
    jns     .Lfb_abs1
    negq    %rcx
.Lfb_abs1:
    movq    %rcx, (%rsp)            # 当前最优差值
    movl    %r14d, %r15d            # 当前最优 value

    testl   %r14d, %r14d
    jz      .Lfb_finish
    movl    %r14d, %edx
    decl    %edx
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lsum_capped
    movq    %rax, %rcx
    subq    %r13, %rcx
    jns     .Lfb_abs2
    negq    %rcx
.Lfb_abs2:
    cmpq    (%rsp), %rcx
    jg      .Lfb_finish
    movq    %rcx, (%rsp)
    movl    %r14d, %r15d
    decl    %r15d

.Lfb_finish:
    movl    %r15d, %eax
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findBestValue, .-findBestValue

# long long sum_capped(int *arr, int n, int cap)
# rdi = arr, esi = n, edx = cap, 返回值 rax
.Lsum_capped:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lsc_loop:
    cmpl    %esi, %ecx
    jge     .Lsc_done
    movl    (%rdi,%rcx,4), %r8d
    cmpl    %edx, %r8d
    jle     .Lsc_add
    movl    %edx, %r8d
.Lsc_add:
    addq    %r8, %rax
    incl    %ecx
    jmp     .Lsc_loop
.Lsc_done:
    ret

    .section .note.GNU-stack,"",@progbits