# LeetCode 2150. Find All Lonely Numbers in the Array
# int *findLonely(int *nums, int numsSize, int *returnSize)
# 统计每个值出现的次数。x 是孤独数当且仅当 count[x] 等于 1
# 且 x-1、x+1 都没有出现过。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  findLonely
    .type   findLonely, @function
findLonely:
    leaq    lonely_count(%rip), %r8
    xorl    %ecx, %ecx
.Lfl_clear:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $100002, %ecx
    jl      .Lfl_clear

    xorl    %ecx, %ecx
.Lfl_count:
    cmpl    %esi, %ecx
    jge     .Lfl_scan
    movl    (%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lfl_count

.Lfl_scan:
    leaq    lonely_result(%rip), %r9
    xorl    %r10d, %r10d            # 结果长度
    xorl    %ecx, %ecx              # x = 0..100000
.Lfl_scan_loop:
    cmpl    $100001, %ecx
    jge     .Lfl_done
    cmpl    $1, (%r8,%rcx,4)
    jne     .Lfl_next
    testl   %ecx, %ecx
    jz      .Lfl_no_left
    cmpl    $0, -4(%r8,%rcx,4)
    jne     .Lfl_next
.Lfl_no_left:
    cmpl    $100000, %ecx
    jge     .Lfl_no_right
    cmpl    $0, 4(%r8,%rcx,4)
    jne     .Lfl_next
.Lfl_no_right:
    movl    %ecx, (%r9,%r10,4)
    incl    %r10d
.Lfl_next:
    incl    %ecx
    jmp     .Lfl_scan_loop

.Lfl_done:
    movl    %r10d, (%rdx)
    movq    %r9, %rax
    ret
    .size   findLonely, .-findLonely

    .bss
    .align  4
lonely_count:
    .zero   400008
lonely_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits