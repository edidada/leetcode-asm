# LeetCode 1814. Count Nice Pairs in an Array
# int countNicePairs(int *nums, int numsSize)
# 对每个 nums[i] 计算 key = nums[i] - reverse(nums[i])，
# 相同 key 的元素两两组成 nice pair。排序后统计相同 key 的组内组合数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  countNicePairs
    .type   countNicePairs, @function
countNicePairs:
    cmpl    $2, %esi
    jl      .Lnp_zero
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movl    %esi, %r12d             # n
    movq    %rdi, %r13              # nums
    leaq    nice_keys(%rip), %r14

    xorl    %ebx, %ebx
.Lnp_build:
    cmpl    %r12d, %ebx
    jge     .Lnp_sorted
    movl    (%r13,%rbx,4), %edi
    call    .Lreverse_int
    movl    (%r13,%rbx,4), %ecx
    subl    %eax, %ecx
    movl    %ecx, (%r14,%rbx,4)
    incl    %ebx
    jmp     .Lnp_build

.Lnp_sorted:
    movq    %r14, %rdi
    movl    %r12d, %esi
    call    .Lheap_sort_i32

    xorl    %r9d, %r9d              # 总对数（64 位）
    movl    $1, %r10d               # 当前相同 key 的连续长度
    movl    $1, %r8d
.Lnp_count:
    cmpl    %r12d, %r8d
    jge     .Lnp_close_final
    movl    (%r14,%r8,4), %eax
    cmpl    -4(%r14,%r8,4), %eax
    je      .Lnp_same
    # 关闭上一段
    movl    %r10d, %eax
    decl    %eax
    movl    %r10d, %ecx
    imulq   %rcx, %rax
    shrq    $1, %rax
    addq    %rax, %r9
    movl    $1, %r10d
    jmp     .Lnp_next
.Lnp_same:
    incl    %r10d
.Lnp_next:
    incl    %r8d
    jmp     .Lnp_count

.Lnp_close_final:
    movl    %r10d, %eax
    decl    %eax
    movl    %r10d, %ecx
    imulq   %rcx, %rax
    shrq    $1, %rax
    addq    %rax, %r9

    movq    %r9, %rax
    xorl    %edx, %edx
    movq    $1000000007, %rcx
    divq    %rcx
    movl    %edx, %eax

    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

.Lnp_zero:
    xorl    %eax, %eax
    ret
    .size   countNicePairs, .-countNicePairs

# int reverse_int(int x)
.Lreverse_int:
    xorl    %r9d, %r9d
    movl    %edi, %eax
.Lri_loop:
    testl   %eax, %eax
    jz      .Lri_done
    imull   $10, %r9d, %r9d
    xorl    %edx, %edx
    movl    $10, %ecx
    divl    %ecx
    addl    %edx, %r9d
    jmp     .Lri_loop
.Lri_done:
    movl    %r9d, %eax
    ret

# void heap_sort_i32(int *a, int n)
.Lheap_sort_i32:
    cmpl    $2, %esi
    jl      .Lhs_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lhs_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift_down_i32
    decl    %r13d
    jns     .Lhs_build

    movl    %r12d, %r13d
    decl    %r13d
.Lhs_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift_down_i32
    decl    %r13d
    jnz     .Lhs_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lhs_ret:
    ret

# void sift_down_i32(int *a, int start, int end)  end 为开区间
.Lsift_down_i32:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lsd_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lsd_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lsd_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lsd_no_right
    movl    %r9d, %ecx
.Lsd_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lsd_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lsd_loop
.Lsd_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
nice_keys:
    .zero   400000

    .section .note.GNU-stack,"",@progbits