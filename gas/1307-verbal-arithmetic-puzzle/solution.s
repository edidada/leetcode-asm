# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1307. Verbal Arithmetic Puzzle
    # bool isSolvable(char** words, int wordsSize, char* result)
    #
    # 给每个字母一个十进制权重（按位权在加数里加、在结果里减），
    # 问题变成找互不相同的数字使 Σ coeff[c]*digit[c] == 0。
    # 字母按 |coeff| 降序做 DFS，用「剩余权重*9」剪枝。
    .bss
    .balign 16
coef13:
    .zero 12 * 4
lead13:
    .zero 12 * 4
co27:
    .zero 26 * 4
ld27:
    .zero 26 * 4
m13:
    .zero 1 * 4
    .section .rodata
pow10:
    .quad 1, 10, 100, 1000, 10000, 100000, 1000000, 10000000
    .text
    # edi = 序号, esi = 已用数字掩码, edx = 当前累加值 => eax = 是否可行
dfs13:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d
    movl %esi, %r13d
    movl %edx, %r14d
    movl m13(%rip), %eax
    cmpl %eax, %r12d
    jne .Ldfs13go
    xorl %eax, %eax
    testl %r14d, %r14d
    sete %al
    jmp .Ldfs13ret
.Ldfs13go:
    # 剪枝：|acc| 不能超过 剩余 |coef| 之和 * 9
    xorl %ecx, %ecx
    movl %r12d, %r9d
.Ldfs13sum:
    cmpl m13(%rip), %r9d
    jge .Ldfs13sumd
    leaq coef13(%rip), %r8
    movl (%r8,%r9,4), %r10d
    movl %r10d, %eax
    sarl $31, %eax
    xorl %eax, %r10d
    subl %eax, %r10d
    addl %r10d, %ecx
    incl %r9d
    jmp .Ldfs13sum
.Ldfs13sumd:
    imull $9, %ecx, %ecx
    movl %r14d, %eax
    movl %eax, %r10d
    sarl $31, %r10d
    xorl %r10d, %eax
    subl %r10d, %eax
    cmpl %ecx, %eax
    jg .Ldfs13false_ret
    xorl %ebx, %ebx
.Ldfs13dl:
    cmpl $10, %ebx
    jge .Ldfs13false_ret
    btl %ebx, %r13d
    jc .Ldfs13dln
    leaq lead13(%rip), %r8
    movl (%r8,%r12,4), %eax
    testl %eax, %eax
    jz .Ldfs13okz
    testl %ebx, %ebx
    jz .Ldfs13dln
.Ldfs13okz:
    leaq coef13(%rip), %r8
    movl (%r8,%r12,4), %eax
    imull %ebx, %eax
    addl %r14d, %eax
    leal 1(%r12d), %edi
    movl %r13d, %esi
    btsl %ebx, %esi
    movl %eax, %edx
    call dfs13
    testl %eax, %eax
    jnz .Ldfs13true_ret
.Ldfs13dln:
    incl %ebx
    jmp .Ldfs13dl
.Ldfs13true_ret:
    movl $1, %eax
    jmp .Ldfs13ret
.Ldfs13false_ret:
    xorl %eax, %eax
.Ldfs13ret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl isSolvable
isSolvable:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r14
    leaq co27(%rip), %rdi
    movl $52, %ecx
    xorl %eax, %eax
    rep stosl
    # ---- 加数权重 ----
    xorl %r13d, %r13d
.LisSolvablewl:
    cmpl %r12d, %r13d
    jge .LisSolvablerd
    movq (%rbx,%r13,8), %r15
    xorl %r8d, %r8d
.LisSolvablewlen:
    cmpb $0, (%r15,%r8,1)
    je .LisSolvablewd
    incl %r8d
    jmp .LisSolvablewlen
.LisSolvablewd:
    cmpl $1, %r8d
    jle .LisSolvablewp0
    movzbl (%r15), %eax
    subl $65, %eax
    leaq ld27(%rip), %rdi
    movl $1, (%rdi,%rax,4)
.LisSolvablewp0:
    xorl %ecx, %ecx
.LisSolvablewp:
    cmpl %r8d, %ecx
    jge .LisSolvablewn
    movl %r8d, %eax
    decl %eax
    subl %ecx, %eax
    movzbl (%r15,%rcx,1), %edx
    subl $65, %edx
    leaq pow10(%rip), %rdi
    movq (%rdi,%rax,8), %rdi
    leaq co27(%rip), %rsi
    movl (%rsi,%rdx,4), %eax
    addl %edi, %eax
    movl %eax, (%rsi,%rdx,4)
    incl %ecx
    jmp .LisSolvablewp
.LisSolvablewn:
    incl %r13d
    jmp .LisSolvablewl
    # ---- 结果权重 ----
.LisSolvablerd:
    movq %r14, %r15
    xorl %r8d, %r8d
.LisSolvablerlen:
    cmpb $0, (%r15,%r8,1)
    je .LisSolvablerd2
    incl %r8d
    jmp .LisSolvablerlen
.LisSolvablerd2:
    cmpl $1, %r8d
    jle .LisSolvablerp0
    movzbl (%r15), %eax
    subl $65, %eax
    leaq ld27(%rip), %rdi
    movl $1, (%rdi,%rax,4)
.LisSolvablerp0:
    xorl %ecx, %ecx
.LisSolvablerp:
    cmpl %r8d, %ecx
    jge .LisSolvablern
    movl %r8d, %eax
    decl %eax
    subl %ecx, %eax
    movzbl (%r15,%rcx,1), %edx
    subl $65, %edx
    leaq pow10(%rip), %rdi
    movq (%rdi,%rax,8), %rdi
    leaq co27(%rip), %rsi
    movl (%rsi,%rdx,4), %eax
    subl %edi, %eax
    movl %eax, (%rsi,%rdx,4)
    incl %ecx
    jmp .LisSolvablerp
    # ---- 收集非零系数 ----
.LisSolvablern:
    xorl %r13d, %r13d
    xorl %r12d, %r12d
.LisSolvablebc:
    cmpl $26, %r13d
    jge .LisSolvablebcd
    leaq co27(%rip), %rdi
    movl (%rdi,%r13,4), %eax
    testl %eax, %eax
    jz .LisSolvablebcn
    leaq coef13(%rip), %rdi
    movl %eax, (%rdi,%r12,4)
    leaq ld27(%rip), %rdi
    movl (%rdi,%r13,4), %eax
    leaq lead13(%rip), %rdi
    movl %eax, (%rdi,%r12,4)
    incl %r12d
.LisSolvablebcn:
    incl %r13d
    jmp .LisSolvablebc
.LisSolvablebcd:
    movl %r12d, m13(%rip)
    cmpl $10, %r12d
    jle .LisSolvablesrt
    xorl %eax, %eax
    jmp .LisSolvableret
    # ---- 选择排序：|coef| 降序 ----
.LisSolvablesrt:
    xorl %ecx, %ecx
.LisSolvableo1:
    cmpl %r12d, %ecx
    jge .LisSolvablesd
    movl %ecx, %edx
    movl %ecx, %r8d
    incl %r8d
.LisSolvableo2:
    cmpl %r12d, %r8d
    jge .LisSolvableo2d
    leaq coef13(%rip), %rdi
    movl (%rdi,%rdx,4), %eax
    movl %eax, %r9d
    sarl $31, %r9d
    xorl %r9d, %eax
    subl %r9d, %eax
    movl (%rdi,%r8,4), %r10d
    movl %r10d, %r11d
    sarl $31, %r11d
    xorl %r11d, %r10d
    subl %r11d, %r10d
    cmpl %eax, %r10d
    jle .LisSolvableo2n
    movl %r8d, %edx
.LisSolvableo2n:
    incl %r8d
    jmp .LisSolvableo2
.LisSolvableo2d:
    cmpl %ecx, %edx
    je .LisSolvableo1n
    leaq coef13(%rip), %rdi
    movl (%rdi,%rcx,4), %eax
    movl (%rdi,%rdx,4), %r8d
    movl %r8d, (%rdi,%rcx,4)
    movl %eax, (%rdi,%rdx,4)
    leaq lead13(%rip), %rdi
    movl (%rdi,%rcx,4), %eax
    movl (%rdi,%rdx,4), %r8d
    movl %r8d, (%rdi,%rcx,4)
    movl %eax, (%rdi,%rdx,4)
.LisSolvableo1n:
    incl %ecx
    jmp .LisSolvableo1
.LisSolvablesd:
    testl %r12d, %r12d
    jnz .LisSolvabledfs
    movl $1, %eax
    jmp .LisSolvableret
.LisSolvabledfs:
    xorl %edi, %edi
    xorl %esi, %esi
    xorl %edx, %edx
    call dfs13
.LisSolvableret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

