# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1487. Making File Names Unique
    # char** getFolderNames(char** names, int namesSize, int* returnSize)
    #
    # 开放寻址哈希表存"已占用的名字"及其下一个可用后缀 k；
    # 冲突时尝试 name(k)，仍冲突就 k+1。
    .bss
keys87:
    .zero 262144 * 8
vals87:
    .zero 262144 * 4
res87:
    .zero 50005 * 8
arena87:
    .zero 3000000 * 1
dig87:
    .zero 16 * 1
    .text
    # rdi = 字符串 -> rax = 槽位（找到或空槽），rdx = 1 表示已存在
lookup87:
    movq %rdi, %r8
    movq $5381, %rax
    movq %rdi, %rsi
.Llookup87h:
    movzbl (%rsi), %ecx
    testl %ecx, %ecx
    jz .Llookup87hd
    imulq $33, %rax, %rax
    addq %rcx, %rax
    incq %rsi
    jmp .Llookup87h
.Llookup87hd:
    andq $262143, %rax
    leaq keys87(%rip), %r10
.Llookup87lp:
    movq (%r10,%rax,8), %rdx
    testq %rdx, %rdx
    jz .Llookup87nf
    movq %rdx, %rsi
    movq %r8, %rdi
    xorl %ecx, %ecx
.Llookup87cm:
    movb (%rsi,%rcx,1), %r9b
    cmpb (%rdi,%rcx,1), %r9b
    jne .Llookup87nx
    testb %r9b, %r9b
    jz .Llookup87fd
    incq %rcx
    jmp .Llookup87cm
.Llookup87nx:
    incq %rax
    andq $262143, %rax
    jmp .Llookup87lp
.Llookup87fd:
    movl $1, %edx
    ret
.Llookup87nf:
    xorl %edx, %edx
    ret
    .globl getFolderNames
getFolderNames:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, (%rsp)
    leaq keys87(%rip), %rdi
    xorl %eax, %eax
    movl $262144, %ecx
    rep stosq
    leaq vals87(%rip), %rdi
    movl $262144, %ecx
    rep stosl
    leaq res87(%rip), %r13
    leaq arena87(%rip), %r14
    leaq keys87(%rip), %r15
    movl $0, 8(%rsp)
.LgetFolderNamesl:
    movl 8(%rsp), %eax
    cmpl %r12d, %eax
    jge .LgetFolderNamesld
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rdi
    movq %rdi, 16(%rsp)
    call lookup87
    testq %rdx, %rdx
    jnz .LgetFolderNamesdup
    movq 16(%rsp), %rdi
    movq %rdi, (%r15,%rax,8)
    leaq vals87(%rip), %r10
    movl $1, (%r10,%rax,4)
    movl 8(%rsp), %eax
    movslq %eax, %rax
    movq 16(%rsp), %rdx
    movq %rdx, (%r13,%rax,8)
    jmp .LgetFolderNamesnx
.LgetFolderNamesdup:
    movq %rax, 24(%rsp)
.LgetFolderNamestry:
    leaq vals87(%rip), %r10
    movq 24(%rsp), %rdx
    movl (%r10,%rdx,4), %ecx  # k
    movl %ecx, 40(%rsp)
    movq %r14, 32(%rsp)  # 候选串起点
    movq 16(%rsp), %rdi
    movq %r14, %rsi
.LgetFolderNamescp:
    movb (%rdi), %al
    movb %al, (%rsi)
    testb %al, %al
    jz .LgetFolderNamescpd
    incq %rdi
    incq %rsi
    jmp .LgetFolderNamescp
.LgetFolderNamescpd:
    movb $40, (%rsi)
    incq %rsi
    movl %ecx, %eax
    xorl %r11d, %r11d
    leaq dig87(%rip), %r10
.LgetFolderNamesdv:
    xorl %edx, %edx
    movl $10, %r9d
    divl %r9d
    addb $48, %dl
    movslq %r11d, %rcx
    movb %dl, (%r10,%rcx,1)
    incl %r11d
    testl %eax, %eax
    jnz .LgetFolderNamesdv
.LgetFolderNamescp2:
    decl %r11d
    movslq %r11d, %rcx
    movb (%r10,%rcx,1), %dl
    movb %dl, (%rsi)
    incq %rsi
    testl %r11d, %r11d
    jnz .LgetFolderNamescp2
    movb $41, (%rsi)
    incq %rsi
    movb $0, (%rsi)
    leaq 1(%rsi), %r14
    movq 32(%rsp), %rdi
    call lookup87
    testq %rdx, %rdx
    jz .LgetFolderNamestake
    movl 40(%rsp), %ecx
    incl %ecx
    movq 24(%rsp), %rdx
    leaq vals87(%rip), %r10
    movl %ecx, (%r10,%rdx,4)
    jmp .LgetFolderNamestry
.LgetFolderNamestake:
    movq 32(%rsp), %rdi
    movq %rdi, (%r15,%rax,8)
    leaq vals87(%rip), %r10
    movl $1, (%r10,%rax,4)
    movq 24(%rsp), %rdx
    movl 40(%rsp), %ecx
    incl %ecx
    movl %ecx, (%r10,%rdx,4)
    movl 8(%rsp), %eax
    movslq %eax, %rax
    movq 32(%rsp), %rdx
    movq %rdx, (%r13,%rax,8)
.LgetFolderNamesnx:
    incl 8(%rsp)
    jmp .LgetFolderNamesl
.LgetFolderNamesld:
    movq (%rsp), %rax
    movl %r12d, (%rax)
    movq %r13, %rax
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

