# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3706. Maximum Distance Between Unequal Words in Array II
    # int maxDistanceBetweenUnequalWords(char **words, int n)
    # 只需考虑两种极端：与首词不同的最右下标、与末词不同的最左下标，取二者距离的最大值。
    #
    # System V AMD64 ABI
    .text
    # rdi, rsi -> eax（0 表示相等）
uw_strcmp:
    xorl %ecx, %ecx
.Luw_strcmpcmp:
    movb (%rdi,%rcx,1), %al
    movb (%rsi,%rcx,1), %dl
    cmpb %dl, %al
    jne .Luw_strcmpdiff
    testb %al, %al
    jz .Luw_strcmpsame
    incl %ecx
    jmp .Luw_strcmpcmp
.Luw_strcmpdiff:
    movzbl %al, %eax
    movzbl %dl, %edx
    subl %edx, %eax
    ret
.Luw_strcmpsame:
    xorl %eax, %eax
    ret
    .globl maxDistanceBetweenUnequalWords
maxDistanceBetweenUnequalWords:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %ebp
    subq $16, %rsp
    movl %ebp, %ecx
    decl %ecx
    movq (%rbx,%rcx,8), %r14
    movl $-1, %r12d
.LmaxDistanceBetweenUnequalWordslast_scan:
    cmpl $0, %ecx
    jl .LmaxDistanceBetweenUnequalWordslast_done
    movq (%rbx), %rdi
    movq (%rbx,%rcx,8), %rsi
    movl %ecx, (%rsp)
    call uw_strcmp
    movl (%rsp), %ecx
    testl %eax, %eax
    jnz .LmaxDistanceBetweenUnequalWordslast_hit
    decl %ecx
    jmp .LmaxDistanceBetweenUnequalWordslast_scan
.LmaxDistanceBetweenUnequalWordslast_hit:
    movl %ecx, %r12d
.LmaxDistanceBetweenUnequalWordslast_done:
    movl $-1, %r13d
    xorl %ecx, %ecx
.LmaxDistanceBetweenUnequalWordsfirst_scan:
    cmpl %ebp, %ecx
    jge .LmaxDistanceBetweenUnequalWordsfirst_done
    movq (%rbx,%rcx,8), %rdi
    movq %r14, %rsi
    movl %ecx, (%rsp)
    call uw_strcmp
    movl (%rsp), %ecx
    testl %eax, %eax
    jnz .LmaxDistanceBetweenUnequalWordsfirst_hit
    incl %ecx
    jmp .LmaxDistanceBetweenUnequalWordsfirst_scan
.LmaxDistanceBetweenUnequalWordsfirst_hit:
    movl %ecx, %r13d
.LmaxDistanceBetweenUnequalWordsfirst_done:
    xorl %eax, %eax
    cmpl $0, %r12d
    jl .LmaxDistanceBetweenUnequalWordscheck_first
    movl %r12d, %eax
    incl %eax
.LmaxDistanceBetweenUnequalWordscheck_first:
    cmpl $0, %r13d
    jl .LmaxDistanceBetweenUnequalWordsret
    movl %ebp, %ecx
    subl %r13d, %ecx
    cmpl %eax, %ecx
    jle .LmaxDistanceBetweenUnequalWordsret
    movl %ecx, %eax
.LmaxDistanceBetweenUnequalWordsret:
    addq $16, %rsp
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

