# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3606. Coupon Code Validator
    # char **validateCoupons(char **code, char **line, unsigned char *active, int n, int *returnSize)
    # 先校验标识符字符集与业务类别，再按类别顺序、类别内字典序做插入排序后返回。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
cv_out:
    .zero 128 * 8
cv_rank:
    .zero 128 * 4
    .text
    # rdi = 字符串 -> eax 是否为合法标识符
cv_valid:
    xorl %ecx, %ecx
.Lcv_validck:
    movzbl (%rdi,%rcx,1), %eax
    testb %al, %al
    jz .Lcv_validend
    cmpb $95, %al
    je .Lcv_validok
    cmpb $48, %al
    jl .Lcv_validbad
    cmpb $57, %al
    jle .Lcv_validok
    cmpb $65, %al
    jl .Lcv_validbad
    cmpb $90, %al
    jle .Lcv_validok
    cmpb $97, %al
    jl .Lcv_validbad
    cmpb $122, %al
    jle .Lcv_validok
    jmp .Lcv_validbad
.Lcv_validok:
    incl %ecx
    jmp .Lcv_validck
.Lcv_validend:
    testl %ecx, %ecx
    jz .Lcv_validbad
    movl $1, %eax
    ret
.Lcv_validbad:
    xorl %eax, %eax
    ret
    # rdi, rsi -> eax 符号比较
cv_strcmp:
    xorl %ecx, %ecx
.Lcv_strcmpcmp:
    movb (%rdi,%rcx,1), %al
    movb (%rsi,%rcx,1), %dl
    cmpb %dl, %al
    jne .Lcv_strcmpdiff
    testb %al, %al
    jz .Lcv_strcmpsame
    incl %ecx
    jmp .Lcv_strcmpcmp
.Lcv_strcmpdiff:
    movzbl %al, %eax
    movzbl %dl, %edx
    subl %edx, %eax
    ret
.Lcv_strcmpsame:
    xorl %eax, %eax
    ret
    # rdi = 字符串 -> eax 类别序号或 -1
cv_line:
    pushq %rdi
    leaq lb0(%rip), %rsi
    call cv_strcmp
    popq %rdi
    testl %eax, %eax
    jz .Lcv_liner0
    pushq %rdi
    leaq lb1(%rip), %rsi
    call cv_strcmp
    popq %rdi
    testl %eax, %eax
    jz .Lcv_liner1
    pushq %rdi
    leaq lb2(%rip), %rsi
    call cv_strcmp
    popq %rdi
    testl %eax, %eax
    jz .Lcv_liner2
    pushq %rdi
    leaq lb3(%rip), %rsi
    call cv_strcmp
    popq %rdi
    testl %eax, %eax
    jz .Lcv_liner3
    movl $-1, %eax
    ret
.Lcv_liner0:
    xorl %eax, %eax
    ret
.Lcv_liner1:
    movl $1, %eax
    ret
.Lcv_liner2:
    movl $2, %eax
    ret
.Lcv_liner3:
    movl $3, %eax
    ret
    .globl validateCoupons
validateCoupons:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movq %rsi, %rbp
    movq %rdx, %r12
    movl %ecx, %r13d
    movq %r8, 8(%rsp)
    leaq cv_out(%rip), %r14
    leaq cv_rank(%rip), %r15
    xorl %ecx, %ecx
    xorl %r11d, %r11d
.LvalidateCouponscollect:
    cmpl %r13d, %ecx
    jge .LvalidateCouponssort
    cmpb $0, (%r12,%rcx,1)
    je .LvalidateCouponscollect_next
    movq (%rbx,%rcx,8), %rdi
    movl %ecx, (%rsp)
    movl %r11d, 16(%rsp)
    call cv_valid
    movl (%rsp), %ecx
    movl 16(%rsp), %r11d
    testl %eax, %eax
    jz .LvalidateCouponscollect_next
    movq (%rbp,%rcx,8), %rdi
    call cv_line
    movl (%rsp), %ecx
    movl 16(%rsp), %r11d
    cmpl $0, %eax
    jl .LvalidateCouponscollect_next
    movl %eax, (%r15,%r11,4)
    movq (%rbx,%rcx,8), %rdi
    movq %rdi, (%r14,%r11,8)
    incl %r11d
.LvalidateCouponscollect_next:
    incl %ecx
    jmp .LvalidateCouponscollect
.LvalidateCouponssort:
    movl %r11d, %r13d
    movl $1, %ecx
.LvalidateCouponsouter:
    cmpl %r13d, %ecx
    jge .LvalidateCouponsdone
    movq (%r14,%rcx,8), %r8
    movl (%r15,%rcx,4), %r9d
    movl %ecx, %r10d
    decl %r10d
.LvalidateCouponsinner:
    cmpl $0, %r10d
    jl .LvalidateCouponsplace
    movl (%r15,%r10,4), %eax
    cmpl %r9d, %eax
    jg .LvalidateCouponsshift
    jl .LvalidateCouponsplace
    movq (%r14,%r10,8), %rdi
    movq %r8, %rsi
    movl %r10d, (%rsp)
    call cv_strcmp
    movl (%rsp), %r10d
    testl %eax, %eax
    jle .LvalidateCouponsplace
.LvalidateCouponsshift:
    movq (%r14,%r10,8), %rax
    movq %rax, 8(%r14,%r10,8)
    movl (%r15,%r10,4), %eax
    movl %eax, 4(%r15,%r10,4)
    decl %r10d
    jmp .LvalidateCouponsinner
.LvalidateCouponsplace:
    incl %r10d
    movq %r8, (%r14,%r10,8)
    movl %r9d, (%r15,%r10,4)
    incl %ecx
    jmp .LvalidateCouponsouter
.LvalidateCouponsdone:
    movq 8(%rsp), %rax
    movl %r13d, (%rax)
    movq %r14, %rax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .rodata
lb0:
    .ascii "electronics"
    .byte 0
lb1:
    .ascii "grocery"
    .byte 0
lb2:
    .ascii "pharmacy"
    .byte 0
lb3:
    .ascii "restaurant"
    .byte 0
    .section .note.GNU-stack,"",@progbits

