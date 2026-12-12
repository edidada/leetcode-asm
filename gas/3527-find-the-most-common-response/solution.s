# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3527. Find the Most Common Response
    # char *findCommonResponse(char ***responses, int responsesSize, int *responsesColSize, int *returnSize)
    # 先按天去重，再用线性表对每个回答累计天数；最后取出现天数最多者，并列时取字典序最小。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
rc_cnt:
    .zero 128 * 4
rc_name:
    .zero 128 * 1
rc_distinct:
    .zero 1 * 4
    .text
    # rdi, rsi -> eax 比较结果
rc_strcmp:
    xorl %ecx, %ecx
.Lrc_strcmpcmp_loop:
    movb (%rdi,%rcx,1), %al
    movb (%rsi,%rcx,1), %dl
    cmpb %dl, %al
    jne .Lrc_strcmpdiff
    testb %al, %al
    jz .Lrc_strcmpsame
    incl %ecx
    jmp .Lrc_strcmpcmp_loop
.Lrc_strcmpdiff:
    movzbl %al, %eax
    movzbl %dl, %edx
    subl %edx, %eax
    ret
.Lrc_strcmpsame:
    xorl %eax, %eax
    ret
    .globl findCommonResponse
findCommonResponse:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $72, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movq %rcx, %r14
    leaq rc_cnt(%rip), %r15
    leaq rc_distinct(%rip), %rax
    movl $0, (%rax)
    xorl %ecx, %ecx
.LfindCommonResponsezero:
    cmpl $128, %ecx
    jge .LfindCommonResponseday_setup
    movl $0, (%r15,%rcx,4)
    incl %ecx
    jmp .LfindCommonResponsezero
.LfindCommonResponseday_setup:
    xorl %ebp, %ebp
.LfindCommonResponseday:
    cmpl %r12d, %ebp
    jge .LfindCommonResponsepick
    movq (%rbx,%rbp,8), %rax
    movq %rax, 24(%rsp)
    movl $0, (%rsp)
.LfindCommonResponseitem:
    movl (%rsp), %r8d
    cmpl (%r13,%rbp,4), %r8d
    jge .LfindCommonResponsenext_day
    movq 24(%rsp), %rax
    movq (%rax,%r8,8), %r9
    movq %r9, 8(%rsp)
    movl $0, 32(%rsp)
.LfindCommonResponsedup:
    movl 32(%rsp), %ecx
    cmpl (%rsp), %ecx
    jge .LfindCommonResponseunique
    movq 24(%rsp), %rax
    movq (%rax,%rcx,8), %rdi
    movq 8(%rsp), %rsi
    call rc_strcmp
    testl %eax, %eax
    jz .LfindCommonResponseskip_item
    incl 32(%rsp)
    jmp .LfindCommonResponsedup
.LfindCommonResponseunique:
    movl $0, 48(%rsp)
.LfindCommonResponsefind:
    movl 48(%rsp), %ecx
    leaq rc_distinct(%rip), %rax
    cmpl (%rax), %ecx
    jge .LfindCommonResponseappend
    leaq rc_name(%rip), %rdi
    movl %ecx, %eax
    shll $4, %eax
    addq %rax, %rdi
    movq 8(%rsp), %rsi
    call rc_strcmp
    testl %eax, %eax
    jz .LfindCommonResponsefound
    incl 48(%rsp)
    jmp .LfindCommonResponsefind
.LfindCommonResponseappend:
    leaq rc_distinct(%rip), %rax
    movl (%rax), %eax
    cmpl $128, %eax
    jge .LfindCommonResponseskip_item
    leaq rc_name(%rip), %rdi
    movl %eax, %ecx
    shll $4, %ecx
    addq %rcx, %rdi
    movq 8(%rsp), %rsi
    xorl %ecx, %ecx
.LfindCommonResponsecopy:
    movb (%rsi,%rcx,1), %dl
    movb %dl, (%rdi,%rcx,1)
    testb %dl, %dl
    jz .LfindCommonResponsecopy_done
    incl %ecx
    cmpl $15, %ecx
    jl .LfindCommonResponsecopy
    movb $0, 15(%rdi)
.LfindCommonResponsecopy_done:
    leaq rc_distinct(%rip), %rax
    movl (%rax), %ecx
    incl %ecx
    movl %ecx, (%rax)
    movl %ecx, 48(%rsp)
    decl 48(%rsp)
.LfindCommonResponsefound:
    incl 48(%rsp)
    movl 48(%rsp), %ecx
    incl -4(%r15,%rcx,4)
.LfindCommonResponseskip_item:
    incl (%rsp)
    jmp .LfindCommonResponseitem
.LfindCommonResponsenext_day:
    incl %ebp
    jmp .LfindCommonResponseday
.LfindCommonResponsepick:
    movl $0, 16(%rsp)
    movl $0, 56(%rsp)
    movl $0, 48(%rsp)
.LfindCommonResponsebest:
    movl 48(%rsp), %ecx
    leaq rc_distinct(%rip), %rax
    cmpl (%rax), %ecx
    jge .LfindCommonResponsebest_done
    movl (%r15,%rcx,4), %eax
    cmpl 56(%rsp), %eax
    jl .LfindCommonResponsebest_next
    jg .LfindCommonResponsebest_new
    leaq rc_name(%rip), %rdi
    movl %ecx, %eax
    shll $4, %eax
    addq %rax, %rdi
    leaq rc_name(%rip), %rsi
    movl 16(%rsp), %edx
    shll $4, %edx
    addq %rdx, %rsi
    call rc_strcmp
    testl %eax, %eax
    jge .LfindCommonResponsebest_next
.LfindCommonResponsebest_new:
    movl 48(%rsp), %ecx
    movl %ecx, 16(%rsp)
    movl (%r15,%rcx,4), %eax
    movl %eax, 56(%rsp)
.LfindCommonResponsebest_next:
    incl 48(%rsp)
    jmp .LfindCommonResponsebest
.LfindCommonResponsebest_done:
    movl $1, (%r14)
    leaq rc_name(%rip), %rax
    movl 16(%rsp), %ecx
    shll $4, %ecx
    addq %rcx, %rax
    addq $72, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

