# LeetCode 2294. Partition Array Such That Maximum Difference Is K
# int partitionArray(int *nums, int numsSize, int k)
# 先排序。为了让组数最少，每一组应尽量包含更多元素。
# 从当前最小值开始，把所有不超过 最小值 + k 的元素都放进同一组，
# 然后从下一个未分组元素继续，统计组数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  partitionArray
    .type   partitionArray, @function
partitionArray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %esi, %r12d             # n
    movl    %edx, %r13d             # k
    leaq    partition_buf(%rip), %rbx

    xorl    %ecx, %ecx
.Lpa_copy:
    cmpl    %r12d, %ecx
    jge     .Lpa_sort
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lpa_copy

.Lpa_sort:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lpartition_sort

    xorl    %r14d, %r14d            # i = 0
    xorl    %r15d, %r15d            # 组数
.Lpa_group_loop:
    cmpl    %r12d, %r14d
    jge     .Lpa_done
    incl    %r15d
    movl    (%rbx,%r14,4), %eax     # 当前组最小值
    leal    1(%r14), %ecx
.Lpa_extend:
    cmpl    %r12d, %ecx
    jge     .Lpa_set_next
    movl    (%rbx,%rcx,4), %edx
    subl    %eax, %edx
    cmpl    %r13d, %edx
    jg      .Lpa_set_next
    incl    %ecx
    jmp     .Lpa_extend
.Lpa_set_next:
    movl    %ecx, %r14d
    jmp     .Lpa_group_loop

.Lpa_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   partitionArray, .-partitionArray

# partition_sort(int *a, int n) —— 原地堆排序（升序）
.Lpartition_sort:
    cmpl    $2, %esi
    jl      .Lps_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lps_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lpartition_sift
    decl    %r13d
    jns     .Lps_build

    movl    %r12d, %r13d
    decl    %r13d
.Lps_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lpartition_sift
    decl    %r13d
    jnz     .Lps_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lps_ret:
    ret

# partition_sift(int *a, int start, int end)，end 为开区间
.Lpartition_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lpsi_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lpsi_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lpsi_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lpsi_no_right
    movl    %r9d, %ecx
.Lpsi_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lpsi_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lpsi_loop
.Lpsi_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
partition_buf:
    .zero   400000

    .section .note.GNU-stack,"",@progbits