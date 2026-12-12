# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1249. Minimum Remove to Make Valid Parentheses
    # char* minRemoveToMakeValid(char* s)
    #
    # 栈记录未匹配的 '(' 位置；遇到 ')' 且栈空则该 ')' 标记删除。
    # 最后栈里剩下的 '(' 全部标记删除，再把保留字符压实到原缓冲区。
    .bss
    .balign 8
mr_stack:
    .zero 100005 * 4
mr_del:
    .zero 100005 * 1
    .text
    .globl minRemoveToMakeValid
minRemoveToMakeValid:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx
    xorl %r12d, %r12d  # 长度
.LminRemoveToMakeValidl1:
    movzbl (%rbx,%r12,1), %eax
    testb %al, %al
    je .LminRemoveToMakeValidl1d
    incl %r12d
    jmp .LminRemoveToMakeValidl1
.LminRemoveToMakeValidl1d:
    leaq mr_del(%rip), %rdi
    movl %r12d, %ecx
    xorl %eax, %eax
    rep stosb
    leaq mr_stack(%rip), %r13
    xorl %r8d, %r8d  # 栈深
    xorl %ecx, %ecx
.LminRemoveToMakeValidl2:
    cmpl %r12d, %ecx
    jge .LminRemoveToMakeValidl2d
    movzbl (%rbx,%rcx,1), %eax
    cmpb $40, %al
    jne .LminRemoveToMakeValidr
    movslq %r8d, %rdx
    movl %ecx, (%r13,%rdx,4)
    incl %r8d
    jmp .LminRemoveToMakeValidn
.LminRemoveToMakeValidr:
    cmpb $41, %al
    jne .LminRemoveToMakeValidn
    testl %r8d, %r8d
    jz .LminRemoveToMakeValidmarkdel
    decl %r8d
    jmp .LminRemoveToMakeValidn
.LminRemoveToMakeValidmarkdel:
    leaq mr_del(%rip), %rdi
    movslq %ecx, %rdx
    movb $1, (%rdi,%rdx,1)
.LminRemoveToMakeValidn:
    incl %ecx
    jmp .LminRemoveToMakeValidl2
.LminRemoveToMakeValidl2d:
    xorl %ecx, %ecx
.LminRemoveToMakeValidl3:
    cmpl %r8d, %ecx
    jge .LminRemoveToMakeValidl3d
    movslq %ecx, %rdx
    movl (%r13,%rdx,4), %eax
    leaq mr_del(%rip), %rdi
    cdqe 
    movb $1, (%rdi,%rax,1)
    incl %ecx
    jmp .LminRemoveToMakeValidl3
.LminRemoveToMakeValidl3d:
    xorl %r9d, %r9d
    xorl %ecx, %ecx
.LminRemoveToMakeValidl4:
    cmpl %r12d, %ecx
    jge .LminRemoveToMakeValidl4d
    leaq mr_del(%rip), %rdi
    movslq %ecx, %rdx
    cmpb $0, (%rdi,%rdx,1)
    jne .LminRemoveToMakeValidl4n
    movzbl (%rbx,%rdx,1), %eax
    movslq %r9d, %r10
    movb %al, (%rbx,%r10,1)
    incl %r9d
.LminRemoveToMakeValidl4n:
    incl %ecx
    jmp .LminRemoveToMakeValidl4
.LminRemoveToMakeValidl4d:
    movslq %r9d, %r10
    movb $0, (%rbx,%r10,1)
    movq %rbx, %rax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

