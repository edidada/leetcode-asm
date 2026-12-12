# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1604. Alert Using Same Key-Card Three or More Times in a One Hour Period
    # char** alertNames(char** keyName, int keyNameSize, char** keyTime, int keyTimeSize, int* returnSize)
    .equ MXQ, 100005
    .bss
nmp04:
    .zero 100005 * 8
tim04:
    .zero 100005 * 4
idx04:
    .zero 100005 * 4
out04:
    .zero 1005 * 8
cnt04:
    .zero 1 * 4
    .text
    # strcmp 风格：rdi/ rsi 为字符串指针 -> eax = -1/0/1
scmp04:
    xorl %ecx, %ecx
.Lscmp04l:
    movzbl (%rdi,%rcx,1), %eax
    movzbl (%rsi,%rcx,1), %edx
    cmpl %edx, %eax
    jl .Lscmp04lt
    jg .Lscmp04gt
    testl %eax, %eax
    jz .Lscmp04eq
    incl %ecx
    jmp .Lscmp04l
.Lscmp04lt:
    movl $-1, %eax
    ret
.Lscmp04gt:
    movl $1, %eax
    ret
.Lscmp04eq:
    xorl %eax, %eax
    ret
    # 按 (名字, 时间) 比较索引
cmp104:
    pushq %rbx
    pushq %r12
    movl (%rdi), %r12d
    movl (%rsi), %ebx
    leaq nmp04(%rip), %r8
    movslq %r12d, %rax
    movq (%r8,%rax,8), %rdi
    movslq %ebx, %rax
    movq (%r8,%rax,8), %rsi
    call scmp04
    testl %eax, %eax
    jnz .Lcmp104d
    leaq tim04(%rip), %r8
    movslq %r12d, %rax
    movl (%r8,%rax,4), %eax
    movslq %ebx, %rdx
    movl (%r8,%rdx,4), %edx
    cmpl %edx, %eax
    jl .Lcmp104lt
    jg .Lcmp104gt
    xorl %eax, %eax
    jmp .Lcmp104d
.Lcmp104lt:
    movl $-1, %eax
    jmp .Lcmp104d
.Lcmp104gt:
    movl $1, %eax
.Lcmp104d:
    popq %r12
    popq %rbx
    ret
    # 名称排序
cmpnm04:
    pushq %rbx
    movq (%rdi), %rbx
    movq (%rsi), %rsi
    movq %rbx, %rdi
    call scmp04
    popq %rbx
    ret
    .globl alertNames
alertNames:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rsp, %rbp
    movq %rdi, %rbx  # keyName
    movl %esi, %r12d  # n
    movq %rdx, %r13  # keyTime
    movq %r8, %r14  # returnSize
    # 复制名字指针与时间
    leaq nmp04(%rip), %r8
    leaq tim04(%rip), %r9
    leaq idx04(%rip), %r10
    xorl %ecx, %ecx
.LalertNamescp:
    cmpl %r12d, %ecx
    jge .LalertNamescpd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    movq %rdx, (%r8,%rax,8)
    movq (%r13,%rax,8), %rdx
    # 解析 HH:MM
    movzbl (%rdx), %esi
    subl $48, %esi
    imull $10, %esi, %esi
    movzbl 1(%rdx), %edi
    subl $48, %edi
    addl %edi, %esi
    imull $60, %esi, %esi
    movzbl 3(%rdx), %edi
    subl $48, %edi
    imull $10, %edi, %edi
    movzbl 4(%rdx), %r11d
    subl $48, %r11d
    addl %r11d, %edi
    addl %edi, %esi
    movl %esi, (%r9,%rax,4)
    movl %ecx, (%r10,%rax,4)
    incl %ecx
    jmp .LalertNamescp
.LalertNamescpd:
    leaq idx04(%rip), %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp104(%rip), %rcx
    call qsort@PLT
    movl $0, cnt04(%rip)
    xorl %ecx, %ecx  # i
.LalertNamesgrp:
    cmpl %r12d, %ecx
    jge .LalertNamesgrpd
    movl %ecx, (%rbp)
    # 组范围 [i, j)
    movl %ecx, %r8d
    incl %r8d
.LalertNamesgr:
    cmpl %r12d, %r8d
    jge .LalertNamesgrd
    leaq idx04(%rip), %r9
    movslq %ecx, %rax
    movl (%r9,%rax,4), %eax
    cdqe 
    leaq nmp04(%rip), %r10
    movq (%r10,%rax,8), %rdi
    movslq %r8d, %rax
    movl (%r9,%rax,4), %eax
    cdqe 
    movq (%r10,%rax,8), %rsi
    movq %r8, 8(%rbp)
    movl %ecx, 24(%rbp)
    call scmp04
    movq 8(%rbp), %r8
    movl 24(%rbp), %ecx
    testl %eax, %eax
    jnz .LalertNamesgrd
    incl %r8d
    jmp .LalertNamesgr
.LalertNamesgrd:
    movq %r8, 16(%rbp)  # j
    # 检查窗口
    movl %ecx, %r9d
.LalertNameswin:
    movl %r9d, %eax
    addl $2, %eax
    cmpl 16(%rbp), %eax
    jge .LalertNameswnd
    leaq idx04(%rip), %r10
    leaq tim04(%rip), %r11
    movslq %r9d, %rax
    movl (%r10,%rax,4), %eax
    cdqe 
    movl (%r11,%rax,4), %edi
    movl %r9d, %eax
    addl $2, %eax
    cdqe 
    movl (%r10,%rax,4), %eax
    cdqe 
    movl (%r11,%rax,4), %eax
    subl %edi, %eax
    cmpl $60, %eax
    jg .LalertNameswnx
    # 记录该名字
    leaq idx04(%rip), %r10
    movslq %ecx, %rax
    movl (%r10,%rax,4), %eax
    cdqe 
    leaq out04(%rip), %r11
    movl cnt04(%rip), %edx
    movslq %edx, %rdx
    leaq nmp04(%rip), %r10
    movq (%r10,%rax,8), %rax
    movq %rax, (%r11,%rdx,8)
    incl cnt04(%rip)
    jmp .LalertNameswnd
.LalertNameswnx:
    incl %r9d
    jmp .LalertNameswin
.LalertNameswnd:
    movl 16(%rbp), %ecx
    jmp .LalertNamesgrp
.LalertNamesgrpd:
    # 输出排序
    movl cnt04(%rip), %eax
    testl %eax, %eax
    jz .LalertNamesfin
    leaq out04(%rip), %rdi
    movslq %eax, %rsi
    movl $8, %edx
    leaq cmpnm04(%rip), %rcx
    call qsort@PLT
.LalertNamesfin:
    movl cnt04(%rip), %eax
    movl %eax, (%r14)
    leaq out04(%rip), %rax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

