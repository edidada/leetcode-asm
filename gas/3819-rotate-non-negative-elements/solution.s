# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3819. Rotate Non Negative Elements
    # int *rotateElements(int *nums, int numsSize, int k, int *returnSize)
    # 把非负元素按原顺序取出，左旋 k % m 位后填回原来的非负位置，其它位置保持负数。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize
    .bss
    .balign 8
rn_buf:
    .zero 100005 * 4
rn_res:
    .zero 100005 * 4
    .text
    .globl rotateElements
rotateElements:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rcx, %r15  # returnSize
    leaq rn_buf(%rip), %r14
    xorl %r8d, %r8d  # 非负元素个数
    xorl %ecx, %ecx
.LrotateElementscollect:
    cmpl %r13d, %ecx
    jge .LrotateElementsrotate_prep
    movl (%r12,%rcx,4), %eax
    testl %eax, %eax
    js .LrotateElementscnext
    movl %eax, (%r14,%r8,4)
    incl %r8d
.LrotateElementscnext:
    incl %ecx
    jmp .LrotateElementscollect
.LrotateElementsrotate_prep:
    testl %r8d, %r8d
    jz .LrotateElementswrite_back
    movl %edx, %eax  # k
    xorl %edx, %edx
    divl %r8d  # k % m
    movl %edx, %r11d  # 偏移
.LrotateElementswrite_back:
    xorl %ecx, %ecx  # 数组下标
    xorl %r9d, %r9d  # 非负元素序号
.LrotateElementsfill:
    cmpl %r13d, %ecx
    jge .LrotateElementscopy_out
    movl (%r12,%rcx,4), %eax
    testl %eax, %eax
    js .LrotateElementsfnext
    movl %r9d, %eax
    addl %r11d, %eax
    cmpl %r8d, %eax
    jl .LrotateElementsno_wrap
    subl %r8d, %eax
.LrotateElementsno_wrap:
    cdqe 
    movl (%r14,%rax,4), %eax
    movl %eax, (%r12,%rcx,4)
    incl %r9d
.LrotateElementsfnext:
    incl %ecx
    jmp .LrotateElementsfill
.LrotateElementscopy_out:
    leaq rn_res(%rip), %r10
    xorl %ecx, %ecx
.LrotateElementscopy:
    cmpl %r13d, %ecx
    jge .LrotateElementsfin
    movl (%r12,%rcx,4), %eax
    movl %eax, (%r10,%rcx,4)
    incl %ecx
    jmp .LrotateElementscopy
.LrotateElementsfin:
    movl %r13d, (%r15)
    movq %r10, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

