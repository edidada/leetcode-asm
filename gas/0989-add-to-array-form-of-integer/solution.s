# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 989. Add to Array-Form of Integer
    # int *addToArrayForm(int *num, int numSize, int k, int *returnSize)
    # 从最低位开始做带进位的加法：k 逐位除以 10 取出，剩下来不足的位数继续处理进位。
    #
    # System V AMD64 ABI: rdi = num, esi = numSize, edx = k, rcx = returnSize
    .bss
    .balign 8
af_buf:
    .zero 10005 * 4
    .text
    .globl addToArrayForm
addToArrayForm:
    pushq %rbx
    pushq %rbp
    pushq %r12
    movl $10, %ebx  # 十进制基数
    movq %rcx, %rbp  # returnSize
    leaq af_buf(%rip), %r12
    movl $10004, %r8d  # 写入位置（自尾向前）
    xorl %r9d, %r9d  # 进位
    movl %edx, %r10d  # k
    movl %esi, %ecx
    decl %ecx  # num 当前下标
.LaddToArrayFormloop:
    testl %ecx, %ecx
    jns .LaddToArrayFormbody
    testl %r10d, %r10d
    jnz .LaddToArrayFormbody
    testl %r9d, %r9d
    jz .LaddToArrayFormdone
.LaddToArrayFormbody:
    movl %r9d, %r11d  # sum = 进位
    testl %ecx, %ecx
    js .LaddToArrayFormnok
    movslq %ecx, %rax
    addl (%rdi,%rax,4), %r11d
    decl %ecx
.LaddToArrayFormnok:
    testl %r10d, %r10d
    jz .LaddToArrayFormnodiv
    movl %r10d, %eax
    xorl %edx, %edx
    divl %ebx
    movl %eax, %r10d  # k /= 10
    addl %edx, %r11d  # sum += k % 10
.LaddToArrayFormnodiv:
    movl %r11d, %eax
    xorl %edx, %edx
    divl %ebx  # edx = sum % 10, eax = sum / 10
    movl %eax, %r9d  # 新进位
    movslq %r8d, %rax
    movl %edx, (%r12,%rax,4)
    decl %r8d
    jmp .LaddToArrayFormloop
.LaddToArrayFormdone:
    movl $10004, %eax
    subl %r8d, %eax
    movl %eax, (%rbp)
    leaq 1(%r8), %rdx
    leaq (%r12,%rdx,4), %rax
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

