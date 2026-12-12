# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2418. Sort the People
    # char **sortPeople(char **names, int namesSize, int *heights, int heightsSize, int *returnSize)
    # 按身高降序把名字指针搬进结果数组。
    #
    # System V AMD64 ABI: rdi = names, esi = n, rdx = heights, ecx = heightsSize, r8 = returnSize
    .bss
    .balign 8
sp_idx:
    .zero 1005 * 4
sp_out:
    .zero 1005 * 8
    .text
    .globl sortPeople
sortPeople:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # names
    movl %esi, %r13d  # n
    movq %rdx, %r14  # heights
    movq %r8, %r15  # returnSize
    leaq sp_idx(%rip), %rbx
    xorl %ecx, %ecx
.LsortPeopleinitidx:
    cmpl %r13d, %ecx
    jge .LsortPeoplesortinit
    movslq %ecx, %rax
    movl %ecx, (%rbx,%rax,4)
    incl %ecx
    jmp .LsortPeopleinitidx
.LsortPeoplesortinit:
    movl $1, %ecx
.LsortPeopleouter:
    cmpl %r13d, %ecx
    jge .LsortPeoplebuild
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx  # key 下标
    movslq %edx, %r8
    movl (%r14,%r8,4), %r9d  # key 身高
    movl %ecx, %r10d
.LsortPeopleshift:
    testl %r10d, %r10d
    jz .LsortPeopleplace
    movl %r10d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %r11d  # 前面的下标
    movslq %r11d, %r8
    movl (%r14,%r8,4), %r8d  # 前面的身高
    cmpl %r9d, %r8d
    jge .LsortPeopleplace
    movslq %r10d, %rax
    movl %r11d, (%rbx,%rax,4)
    decl %r10d
    jmp .LsortPeopleshift
.LsortPeopleplace:
    movslq %r10d, %rax
    movl %edx, (%rbx,%rax,4)
    incl %ecx
    jmp .LsortPeopleouter
.LsortPeoplebuild:
    leaq sp_out(%rip), %r9
    xorl %ecx, %ecx
.LsortPeoplebloop:
    cmpl %r13d, %ecx
    jge .LsortPeopledone
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %edx, %rdx
    movq (%r12,%rdx,8), %r10
    movq %r10, (%r9,%rax,8)
    incl %ecx
    jmp .LsortPeoplebloop
.LsortPeopledone:
    movl %r13d, (%r15)
    movq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

