# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3447. Assign Elements to Groups with Constraints
    # int *assignElements(int *groups, int groupsSize, int *elements,
    #                     int elementsSize, int *returnSize)
    # For every element value v, mark all multiples of v that have not been
    # covered yet.  Processing elements in index order guarantees the smallest
    # index is stored first.  Duplicate element values can be skipped safely.
    #
    # System V AMD64 ABI: rdi = groups, esi = groupsSize, rdx = elements,
    #                      ecx = elementsSize, r8 = returnSize
    .bss
    .balign 4
ae_best:
    .zero 100005 * 4
ae_out:
    .zero 100000 * 4
ae_seen:
    .zero 100005 * 1
    .text
    .globl assignElements
assignElements:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # groups
    movl %esi, %r13d  # groupsSize
    movq %rdx, %r14  # elements
    movl %ecx, %r15d  # elementsSize
    movq %r8, %rbp  # returnSize
    # maxGroup
    xorl %ebx, %ebx
    xorl %ecx, %ecx
.LassignElementsmax_loop:
    cmpl %r13d, %ecx
    jge .LassignElementsmax_done
    movl (%r12,%rcx,4), %eax
    cmpl %ebx, %eax
    cmovgl %eax, %ebx
    incl %ecx
    jmp .LassignElementsmax_loop
.LassignElementsmax_done:
    leaq ae_best(%rip), %r8
    leaq ae_seen(%rip), %r9
    xorl %ecx, %ecx
.LassignElementsinit:
    cmpl %ebx, %ecx
    jg .LassignElementsinit_done
    movl $-1, (%r8,%rcx,4)
    movb $0, (%r9,%rcx,1)
    incl %ecx
    jmp .LassignElementsinit
.LassignElementsinit_done:
    xorl %ecx, %ecx  # element index
.LassignElementselem_loop:
    cmpl %r15d, %ecx
    jge .LassignElementselements_done
    movl (%r14,%rcx,4), %eax
    testl %eax, %eax
    jle .LassignElementsnext_elem
    cmpl %ebx, %eax
    jg .LassignElementsnext_elem
    cmpb $0, (%r9,%rax,1)
    jne .LassignElementsnext_elem
    movb $1, (%r9,%rax,1)
    movl %eax, %edx  # m = v
.LassignElementsmultiple_loop:
    cmpl %ebx, %edx
    jg .LassignElementsnext_elem
    cmpl $-1, (%r8,%rdx,4)
    jne .LassignElementsskip_multiple
    movl %ecx, (%r8,%rdx,4)
.LassignElementsskip_multiple:
    addl %eax, %edx
    jmp .LassignElementsmultiple_loop
.LassignElementsnext_elem:
    incl %ecx
    jmp .LassignElementselem_loop
.LassignElementselements_done:
    leaq ae_out(%rip), %r9
    xorl %ecx, %ecx
.LassignElementsout_loop:
    cmpl %r13d, %ecx
    jge .LassignElementsout_done
    movl (%r12,%rcx,4), %eax
    movl (%r8,%rax,4), %eax
    movl %eax, (%r9,%rcx,4)
    incl %ecx
    jmp .LassignElementsout_loop
.LassignElementsout_done:
    movl %r13d, (%rbp)
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

