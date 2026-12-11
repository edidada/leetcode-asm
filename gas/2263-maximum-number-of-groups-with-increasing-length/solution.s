# LeetCode 2263. Maximum Number of Groups With Increasing Length
# int maxIncreasingGroups(int *usageLimits, int usageLimitsSize)
# 排序后贪心累加可用次数。若能构造 1..g 组，需要至少 g*(g+1)/2 个元素。
#
# System V AMD64 ABI: rdi = usageLimits, esi = usageLimitsSize

    .text
# 堆下沉：rdi = 数组, esi = 堆大小, edx = 根下标
.Lsift_down_max:
.Lsd_loop:
    movl    %edx, %eax
    leal    1(%rax,%rax), %ecx      # left child
    cmpl    %esi, %ecx
    jge     .Lsd_done
    movl    (%rdi,%rcx,4), %r8d
    leal    1(%rcx), %r9d
    cmpl    %esi, %r9d
    jge     .Lsd_child_ready
    movl    (%rdi,%r9,4), %r10d
    cmpl    %r8d, %r10d
    jle     .Lsd_child_ready
    movl    %r10d, %r8d
    movl    %r9d, %ecx
.Lsd_child_ready:
    cmpl    (%rdi,%rdx,4), %r8d
    jle     .Lsd_done
    movl    (%rdi,%rdx,4), %r10d
    movl    %r8d, (%rdi,%rdx,4)
    movl    %r10d, (%rdi,%rcx,4)
    movl    %ecx, %edx
    jmp     .Lsd_loop
.Lsd_done:
    ret

# 堆排序：rdi = 数组, esi = 长度
.Lsort_int:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d

    # 建最大堆
    movl    %r13d, %r14d
    shrl    $1, %r14d
    decl    %r14d
.Lsi_build:
    cmpl    $0, %r14d
    jl      .Lsi_build_done
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r14d, %edx
    call    .Lsift_down_max
    decl    %r14d
    jmp     .Lsi_build
.Lsi_build_done:
    movl    %r13d, %r15d
    decl    %r15d                   # end
.Lsi_sort_loop:
    cmpl    $0, %r15d
    jle     .Lsi_done
    movl    (%r12), %eax
    movl    (%r12,%r15,4), %ecx
    movl    %ecx, (%r12)
    movl    %eax, (%r12,%r15,4)

    movq    %r12, %rdi
    movl    %r15d, %esi
    xorl    %edx, %edx
    call    .Lsift_down_max
    decl    %r15d
    jmp     .Lsi_sort_loop

.Lsi_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl  maxIncreasingGroups
    .type   maxIncreasingGroups, @function
maxIncreasingGroups:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    movl    %esi, %r13d

    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lsort_int

    xorl    %ebx, %ebx              # groups
    xorl    %r8d, %r8d              # total usage
    xorl    %ecx, %ecx
.Lmig_loop:
    cmpl    %r13d, %ecx
    jge     .Lmig_done
    movslq  (%r12,%rcx,4), %rax
    addq    %rax, %r8

    leaq    1(%rbx), %rdx
    leaq    1(%rdx), %r9
    imulq   %r9, %rdx
    shrq    $1, %rdx                # (groups+1)*(groups+2)/2
    cmpq    %rdx, %r8
    jl      .Lmig_next
    incl    %ebx
.Lmig_next:
    incl    %ecx
    jmp     .Lmig_loop

.Lmig_done:
    movl    %ebx, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxIncreasingGroups, .-maxIncreasingGroups

    .section .note.GNU-stack,"",@progbits