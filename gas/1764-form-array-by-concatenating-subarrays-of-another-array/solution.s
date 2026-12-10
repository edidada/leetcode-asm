# LeetCode 1764. Form Array by Concatenating Subarrays of Another Array
# bool canChoose(int **groups, int groupsSize, int *groupsColSize,
#                int *nums, int numsSize)
# 贪心：按顺序为每个 group 在 nums 中从当前位置向后寻找第一处完全匹配的连续片段，
# 找到后把扫描位置移到片段末尾。某个 group 找不到匹配则返回 false。
#
# System V AMD64 ABI: rdi = groups, esi = groupsSize, rdx = groupsColSize,
#                     rcx = nums, r8d = numsSize

    .text
    .globl  canChoose
    .type   canChoose, @function
canChoose:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rcx, %r14              # nums
    xorl    %r9d, %r9d              # nums 中的扫描位置
    xorl    %r10d, %r10d            # group 下标

.Lcc_outer:
    cmpl    %esi, %r10d
    jge     .Lcc_true
    movq    (%rdi,%r10,8), %r11     # group 基址
    movl    (%rdx,%r10,4), %ebx     # group 长度
    movl    %r9d, %r12d             # 尝试匹配的起点

.Lcc_search:
    movl    %r12d, %eax
    addl    %ebx, %eax
    cmpl    %r8d, %eax
    jg      .Lcc_false
    xorl    %ecx, %ecx
.Lcc_cmp:
    cmpl    %ebx, %ecx
    jge     .Lcc_found
    movl    (%r11,%rcx,4), %eax
    movl    %r12d, %r13d
    addl    %ecx, %r13d
    cmpl    (%r14,%r13,4), %eax
    jne     .Lcc_next_start
    incl    %ecx
    jmp     .Lcc_cmp
.Lcc_next_start:
    incl    %r12d
    jmp     .Lcc_search

.Lcc_found:
    movl    %r12d, %r9d
    addl    %ebx, %r9d
    incl    %r10d
    jmp     .Lcc_outer

.Lcc_true:
    movl    $1, %eax
    jmp     .Lcc_ret
.Lcc_false:
    xorl    %eax, %eax
.Lcc_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   canChoose, .-canChoose

    .section .note.GNU-stack,"",@progbits