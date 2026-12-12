# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2138. Divide a String Into Groups of Size k
    # char **divideString(char *s, int k, char fill, int *returnSize)
    # 每 k 个字符一组，最后一组不足时用 fill 补齐。
    #
    # System V AMD64 ABI: rdi = s, esi = k, dl = fill, rcx = returnSize
    .bss
    .balign 8
dg_pool:
    .zero 4000 * 1
dg_ptrs:
    .zero 300 * 8
    .text
    .globl divideString
divideString:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movl %esi, %r13d  # k
    movzbl %dl, %r14d  # fill
    movq %rcx, %r15  # returnSize
    leaq dg_pool(%rip), %rbx
    # 字符串长度
    xorl %ecx, %ecx
.LdivideStringlen:
    cmpb $0, (%r12,%rcx,1)
    je .LdivideStringlendone
    incl %ecx
    jmp .LdivideStringlen
.LdivideStringlendone:
    movl %ecx, %r8d  # len
    # 组数 = ceil(len / k)
    movl %r8d, %eax
    xorl %edx, %edx
    divl %r13d
    testl %edx, %edx
    jz .LdivideStringgroups
    incl %eax
.LdivideStringgroups:
    movl %eax, %r9d  # 组数；eax 在下面被复用，先存起来
    movl %eax, %ebp  # 组数
    xorl %r10d, %r10d  # 组下标
.LdivideStringgloop:
    cmpl %ebp, %r10d
    jge .LdivideStringdone
    # 本组起始下标 = g * k
    movl %r10d, %eax
    imull %r13d, %eax  # start
    movl %eax, %r11d
    xorl %edx, %edx  # j
.LdivideStringcloop:
    cmpl %r13d, %edx
    jge .LdivideStringgend
    leal (%r11d,%edx,1), %eax  # 源下标
    cmpl %r8d, %eax
    jl .LdivideStringtake
    movb %r14b, (%rbx,%rdx,1)
    jmp .LdivideStringcnext
.LdivideStringtake:
    cdqe 
    movzbl (%r12,%rax,1), %ecx
    movslq %edx, %rax
    movb %cl, (%rbx,%rax,1)
.LdivideStringcnext:
    incl %edx
    jmp .LdivideStringcloop
.LdivideStringgend:
    movslq %r13d, %rax
    movb $0, (%rbx,%rax,1)
    leaq dg_ptrs(%rip), %rcx
    movslq %r10d, %rax
    movq %rbx, (%rcx,%rax,8)
    movslq %r13d, %rax
    addq %rax, %rbx
    addq $1, %rbx
    incl %r10d
    jmp .LdivideStringgloop
.LdivideStringdone:
    movl %ebp, (%r15)
    leaq dg_ptrs(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

