# LeetCode 1836. Remove Duplicates From an Unsorted Linked List
# struct ListNode *deleteDuplicatesUnsorted(struct ListNode *head)
# 先统计每个值出现次数，再保留出现次数为 1 的节点，删掉其余节点。
#
# ListNode: val 在偏移 0，next 在偏移 8

    .text
    .globl  deleteDuplicatesUnsorted
    .type   deleteDuplicatesUnsorted, @function
deleteDuplicatesUnsorted:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12              # head
    leaq    dup_count(%rip), %r13

    xorl    %ecx, %ecx
.Ldu_zero:
    movl    $0, (%r13,%rcx,4)
    incl    %ecx
    cmpl    $100002, %ecx
    jl      .Ldu_zero

    movq    %r12, %rax
.Ldu_count:
    testq   %rax, %rax
    jz      .Ldu_filter
    movl    (%rax), %ecx
    incl    (%r13,%rcx,4)
    movq    8(%rax), %rax
    jmp     .Ldu_count

.Ldu_filter:
    # 跳过开头需要删除的节点
    movq    %r12, %rax
.Ldu_head_loop:
    testq   %rax, %rax
    jz      .Ldu_null
    movl    (%rax), %ecx
    cmpl    $1, (%r13,%rcx,4)
    je      .Ldu_head_ok
    movq    8(%rax), %rax
    jmp     .Ldu_head_loop

.Ldu_head_ok:
    movq    %rax, %r12              # 新头
    movq    %rax, %rbx              # prev
    movq    8(%rax), %rax           # cur
.Ldu_loop:
    testq   %rax, %rax
    jz      .Ldu_done
    movl    (%rax), %ecx
    cmpl    $1, (%r13,%rcx,4)
    jne     .Ldu_drop
    movq    %rax, %rbx
    movq    8(%rax), %rax
    jmp     .Ldu_loop

.Ldu_drop:
    movq    8(%rax), %rdx
    movq    %rdx, 8(%rbx)
    movq    %rdx, %rax
    jmp     .Ldu_loop

.Ldu_done:
    movq    %r12, %rax
    jmp     .Ldu_ret
.Ldu_null:
    xorl    %eax, %eax
.Ldu_ret:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   deleteDuplicatesUnsorted, .-deleteDuplicatesUnsorted

    .bss
    .align  4
dup_count:
    .zero   400008

    .section .note.GNU-stack,"",@progbits