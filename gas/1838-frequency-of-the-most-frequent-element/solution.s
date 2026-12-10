# LeetCode 1838. Frequency of the Most Frequent Element
# int maxFrequency(int *nums, int numsSize, int k)
# 排序后使用滑动窗口。窗口内把元素都提升到 nums[right] 的成本为
# nums[right] * len - sum，若超过 k 就收缩左边界。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  maxFrequency
    .type   maxFrequency, @function
maxFrequency:
    cmpl    $0, %esi
    jle     .Lmf_zero
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edx, %r13d             # k
    movl    %esi, %r14d             # n
    leaq    freq_sorted(%rip), %r15

    xorl    %ecx, %ecx
.Lmf_copy:
    cmpl    %r14d, %ecx
    jge     .Lmf_sorted
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lmf_copy

.Lmf_sorted:
    movq    %r15, %rdi
    movl    %r14d, %esi
    call    .Lheap_sort_i32

    xorl    %ebx, %ebx              # left
    xorl    %ebp, %ebp              # right
    xorl    %r12d, %r12d            # 窗口和
    xorl    %r11d, %r11d            # best
.Lmf_loop:
    cmpl    %r14d, %ebp
    jge     .Lmf_done
    movl    (%r15,%rbp,4), %eax
    addq    %rax, %r12
.Lmf_inner:
    movl    %ebp, %ecx
    subl    %ebx, %ecx
    incl    %ecx                    # len
    movl    (%r15,%rbp,4), %eax
    imulq   %rcx, %rax
    subq    %r12, %rax              # 提升成本
    cmpq    %r13, %rax
    jle     .Lmf_ok
    movl    (%r15,%rbx,4), %eax
    subq    %rax, %r12
    incl    %ebx
    jmp     .Lmf_inner
.Lmf_ok:
    movl    %ebp, %ecx
    subl    %ebx, %ecx
    incl    %ecx
    cmpl    %r11d, %ecx
    jle     .Lmf_next
    movl    %ecx, %r11d
.Lmf_next:
    incl    %ebp
    jmp     .Lmf_loop

.Lmf_done:
    movl    %r11d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Lmf_zero:
    xorl    %eax, %eax
    ret
    .size   maxFrequency, .-maxFrequency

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

# void sift_down_i32(int *a, int start, int end)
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
freq_sorted:
    .zero   400000

    .section .note.GNU-stack,"",@progbits