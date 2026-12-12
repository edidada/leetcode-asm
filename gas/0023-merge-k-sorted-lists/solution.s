# LeetCode 23. Merge k Sorted Lists
# struct ListNode *mergeKLists(struct ListNode **lists, int listsSize)
#
# 两两归并（分治归并）：每轮把 lists[2i] 与 lists[2i+1] 合成一个，
# 奇数个时把最后一个直接挪到一半位置，轮数 O(log k)。
#
# struct ListNode { int val; struct ListNode *next; } → val 偏移 0，next 偏移 8
#
# System V AMD64 ABI: rdi = lists, esi = listsSize

    .text
# merge2(rdi = a, rsi = b) → rax
.Lmerge2:
    xorq    %rax, %rax              # head
    xorq    %rdx, %rdx              # tail
.Lm_loop:
    testq   %rdi, %rdi
    jz      .Lrest_b
    testq   %rsi, %rsi
    jz      .Lrest_a
    movl    (%rdi), %ecx
    cmpl    (%rsi), %ecx
    jg      .Ltake_b
    movq    %rdi, %r8
    movq    8(%rdi), %rdi
    jmp     .Lappend
.Ltake_b:
    movq    %rsi, %r8
    movq    8(%rsi), %rsi
.Lappend:
    testq   %rdx, %rdx
    jnz     .Lhas_tail
    movq    %r8, %rax
    movq    %r8, %rdx
    jmp     .Lm_loop
.Lhas_tail:
    movq    %r8, 8(%rdx)
    movq    %r8, %rdx
    jmp     .Lm_loop

.Lrest_a:
    movq    %rdi, %r8
    jmp     .Lappend_rest
.Lrest_b:
    movq    %rsi, %r8
.Lappend_rest:
    testq   %rdx, %rdx
    jnz     .Lrest_tail
    movq    %r8, %rax
    ret
.Lrest_tail:
    movq    %r8, 8(%rdx)
    ret

    .globl mergeKLists
    .type mergeKLists, @function
mergeKLists:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # lists
    movl    %esi, %r14d             # count
    testl   %r14d, %r14d
    jz      .Lret_zero

.Lround:
    cmpl    $1, %r14d
    jle     .Lfinish
    movl    %r14d, %ebx
    shrl    $1, %ebx                # half
    xorl    %r15d, %r15d            # i
.Lpairs:
    cmpl    %ebx, %r15d
    jge     .Lpairs_done
    movl    %r15d, %eax
    addl    %eax, %eax
    movslq  %eax, %rax
    movq    (%r12,%rax,8), %rdi
    movq    8(%r12,%rax,8), %rsi
    call    .Lmerge2
    movslq  %r15d, %rcx
    movq    %rax, (%r12,%rcx,8)
    incl    %r15d
    jmp     .Lpairs
.Lpairs_done:
    testl   $1, %r14d
    jz      .Lnext_count
    movl    %r14d, %eax
    decl    %eax
    movslq  %eax, %rax
    movq    (%r12,%rax,8), %rdx
    movslq  %ebx, %rcx
    movq    %rdx, (%r12,%rcx,8)
.Lnext_count:
    movl    %r14d, %eax
    incl    %eax
    shrl    $1, %eax
    movl    %eax, %r14d
    jmp     .Lround

.Lfinish:
    movq    (%r12), %rax
    jmp     .Ldone
.Lret_zero:
    xorq    %rax, %rax
.Ldone:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size mergeKLists, .-mergeKLists

    .section .note.GNU-stack,"",@progbits
