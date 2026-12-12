# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1471. The k Strongest Values in an Array
    # int* getStrongest(int* arr, int arrSize, int k, int* returnSize)
    #
    # 排序后取中位数，双指针从两端按 |x-med| 从大到小取 k 个；差值相同时取较大值。
    .bss
out71:
    .zero 100005 * 4
    .text
cmp71:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp71lt
    jg .Lcmp71gt
    xorl %eax, %eax
    ret
.Lcmp71lt:
    movl $-1, %eax
    ret
.Lcmp71gt:
    movl $1, %eax
    ret
    .globl getStrongest
getStrongest:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    movq %rcx, (%rsp)
    movq %rbx, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp71(%rip), %rcx
    call qsort@PLT
    movl %r12d, %eax
    decl %eax
    sarl $1, %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %ebp
    leaq out71(%rip), %r15
    xorl %r8d, %r8d
    movl %r12d, %r9d
    decl %r9d
    xorl %ecx, %ecx
.LgetStrongestpl:
    cmpl %r13d, %ecx
    jge .LgetStrongestpld
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %eax
    movl %eax, %edx
    subl %ebp, %edx
    movl %edx, %esi
    sarl $31, %esi
    xorl %esi, %edx
    subl %esi, %edx
    movslq %r9d, %rax
    movl (%rbx,%rax,4), %eax
    movl %eax, %edi
    subl %ebp, %edi
    movl %edi, %esi
    sarl $31, %esi
    xorl %esi, %edi
    subl %esi, %edi
    cmpl %edi, %edx
    jle .LgetStrongesttake_right
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %eax
    incl %r8d
    jmp .LgetStrongestput
.LgetStrongesttake_right:
    movslq %r9d, %rax
    movl (%rbx,%rax,4), %eax
    decl %r9d
.LgetStrongestput:
    movslq %ecx, %rdx
    movl %eax, (%r15,%rdx,4)
    incl %ecx
    jmp .LgetStrongestpl
.LgetStrongestpld:
    movq (%rsp), %rax
    movl %r13d, (%rax)
    leaq out71(%rip), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

