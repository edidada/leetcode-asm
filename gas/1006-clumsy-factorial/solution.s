# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1006. Clumsy Factorial
    # int clumsy(int n)
    #
    # 直接模拟 * / + - 的循环顺序。cur 表示当前项，acc 累计已完成项的和。
    .text
    .globl clumsy
clumsy:
    cmpl $1, %edi
    jne .Lclumsyg
    movl $1, %eax
    ret
.Lclumsyg:
    xorl %r8d, %r8d
    movl %edi, %eax
    movl %edi, %ecx
    decl %ecx
    xorl %r9d, %r9d
.Lclumsyl:
    testl %ecx, %ecx
    jle .Lclumsyfin
    cmpl $0, %r9d
    jne .Lclumsyo1
    imull %ecx, %eax
    jmp .Lclumsynx
.Lclumsyo1:
    cmpl $1, %r9d
    jne .Lclumsyo2
    cdq 
    idivl %ecx
    jmp .Lclumsynx
.Lclumsyo2:
    cmpl $2, %r9d
    jne .Lclumsyo3
    addl %eax, %r8d
    movl %ecx, %eax
    jmp .Lclumsynx
.Lclumsyo3:
    addl %eax, %r8d
    movl %ecx, %eax
    negl %eax
.Lclumsynx:
    incl %r9d
    andl $3, %r9d
    decl %ecx
    jmp .Lclumsyl
.Lclumsyfin:
    addl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

