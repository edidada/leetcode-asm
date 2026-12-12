# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1001. Grid Illumination
    # int* gridIllumination(int n, int** lamps, int lampsSize, int* lampsColSize,
    #                       int** queries, int queriesSize, int* queriesColSize, int* returnSize)
    #
    # 用五个开放寻址哈希表分别记录每行、每列、两条对角线上的灯数，以及灯的位置集合。
    # 查询时四个方向任一有灯则亮；随后关闭以该格为中心的 3x3 内的灯。
    extern $malloc
    .equ HCAP, 262144
    .equ HMASK, 262143
    .equ OFF, 1000000000
    .section .rodata
ndr:
    .byte -1, -1, -1, 0, 0, 0, 1, 1, 1
ndc:
    .byte -1, 0, 1, -1, 0, 1, -1, 0, 1
    .bss
    .balign 8
rowk:
    .zero 262144 * 8
rowc:
    .zero 262144 * 4
colk:
    .zero 262144 * 8
colc:
    .zero 262144 * 4
d1k:
    .zero 262144 * 8
d1c:
    .zero 262144 * 4
d2k:
    .zero 262144 * 8
d2c:
    .zero 262144 * 4
lampk:
    .zero 262144 * 8
lampc:
    .zero 262144 * 4
    .text
    .globl gridIllumination
gridIllumination:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movl %edi, %r12d
    movq %rsi, %rbx
    movl %edx, %r13d
    movq %r8, %r14
    movl %r9d, %r15d
    leaq rowk(%rip), %rdi
    movq $-1, %rax
    movl $262144, %ecx
    rep stosq
    leaq colk(%rip), %rdi
    movq $-1, %rax
    movl $262144, %ecx
    rep stosq
    leaq d1k(%rip), %rdi
    movq $-1, %rax
    movl $262144, %ecx
    rep stosq
    leaq d2k(%rip), %rdi
    movq $-1, %rax
    movl $262144, %ecx
    rep stosq
    leaq lampk(%rip), %rdi
    movq $-1, %rax
    movl $262144, %ecx
    rep stosq
    movl $0, 8(%rsp)
.LgridIlluminationll:
    movl 8(%rsp), %eax
    cmpl %r13d, %eax
    jge .LgridIlluminationlld
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rsi
    movl (%rsi), %r8d
    movl 4(%rsi), %r9d
    movl %r8d, 16(%rsp)
    movl %r9d, 20(%rsp)
    movq %r8, %rdx
    shlq $32, %rdx
    movl %r9d, %ecx
    orq %rcx, %rdx
    movq %rdx, 24(%rsp)
    leaq lampk(%rip), %rdi
    leaq lampc(%rip), %rsi
    call hm_get
    testl %eax, %eax
    jnz .LgridIlluminationln
    leaq lampk(%rip), %rdi
    leaq lampc(%rip), %rsi
    movq 24(%rsp), %rdx
    call hm_add
    leaq rowk(%rip), %rdi
    leaq rowc(%rip), %rsi
    movslq 16(%rsp), %rdx
    call hm_add
    leaq colk(%rip), %rdi
    leaq colc(%rip), %rsi
    movslq 20(%rsp), %rdx
    call hm_add
    movslq 16(%rsp), %rdx
    movslq 20(%rsp), %rax
    subq %rax, %rdx
    addq $1000000000, %rdx
    leaq d1k(%rip), %rdi
    leaq d1c(%rip), %rsi
    call hm_add
    movslq 16(%rsp), %rdx
    movslq 20(%rsp), %rax
    addq %rax, %rdx
    leaq d2k(%rip), %rdi
    leaq d2c(%rip), %rsi
    call hm_add
.LgridIlluminationln:
    incl 8(%rsp)
    jmp .LgridIlluminationll
.LgridIlluminationlld:
    movslq %r15d, %rdi
    shlq $2, %rdi
    call malloc wrt ..plt
    movq %rax, (%rsp)
    movl $0, 8(%rsp)
.LgridIlluminationql:
    movl 8(%rsp), %eax
    cmpl %r15d, %eax
    jge .LgridIlluminationqld
    movslq %eax, %rax
    movq (%r14,%rax,8), %rsi
    movl (%rsi), %r8d
    movl 4(%rsi), %r9d
    movl %r8d, 16(%rsp)
    movl %r9d, 20(%rsp)
    xorl %ebp, %ebp
    leaq rowk(%rip), %rdi
    leaq rowc(%rip), %rsi
    movslq 16(%rsp), %rdx
    call hm_get
    orl %eax, %ebp
    leaq colk(%rip), %rdi
    leaq colc(%rip), %rsi
    movslq 20(%rsp), %rdx
    call hm_get
    orl %eax, %ebp
    movslq 16(%rsp), %rdx
    movslq 20(%rsp), %rax
    subq %rax, %rdx
    addq $1000000000, %rdx
    leaq d1k(%rip), %rdi
    leaq d1c(%rip), %rsi
    call hm_get
    orl %eax, %ebp
    movslq 16(%rsp), %rdx
    movslq 20(%rsp), %rax
    addq %rax, %rdx
    leaq d2k(%rip), %rdi
    leaq d2c(%rip), %rsi
    call hm_get
    orl %eax, %ebp
    xorl %eax, %eax
    testl %ebp, %ebp
    setnz %al
    movl 8(%rsp), %ecx
    movslq %ecx, %rcx
    movq (%rsp), %rdx
    movl %eax, (%rdx,%rcx,4)
    movl $0, 40(%rsp)
.LgridIlluminationnl:
    cmpl $9, 40(%rsp)
    jge .LgridIlluminationnld
    movslq 40(%rsp), %rax
    leaq ndr(%rip), %rdi
    movsbl (%rdi,%rax,1), %edx
    addl 16(%rsp), %edx
    leaq ndc(%rip), %rdi
    movsbl (%rdi,%rax,1), %esi
    addl 20(%rsp), %esi
    testl %edx, %edx
    js .LgridIlluminationnn
    cmpl %r12d, %edx
    jge .LgridIlluminationnn
    testl %esi, %esi
    js .LgridIlluminationnn
    cmpl %r12d, %esi
    jge .LgridIlluminationnn
    movl %edx, 32(%rsp)
    movl %esi, 36(%rsp)
    movl %edx, %r10d
    movl %esi, %r11d
    movq %r10, %rdx
    shlq $32, %rdx
    movl %r11d, %ecx
    orq %rcx, %rdx
    movq %rdx, 24(%rsp)
    leaq lampk(%rip), %rdi
    leaq lampc(%rip), %rsi
    call hm_get
    testl %eax, %eax
    jz .LgridIlluminationnn
    leaq lampk(%rip), %rdi
    leaq lampc(%rip), %rsi
    movq 24(%rsp), %rdx
    call hm_del
    leaq rowk(%rip), %rdi
    leaq rowc(%rip), %rsi
    movslq 32(%rsp), %rdx
    call hm_del
    leaq colk(%rip), %rdi
    leaq colc(%rip), %rsi
    movslq 36(%rsp), %rdx
    call hm_del
    movslq 32(%rsp), %rdx
    movslq 36(%rsp), %rax
    subq %rax, %rdx
    addq $1000000000, %rdx
    leaq d1k(%rip), %rdi
    leaq d1c(%rip), %rsi
    call hm_del
    movslq 32(%rsp), %rdx
    movslq 36(%rsp), %rax
    addq %rax, %rdx
    leaq d2k(%rip), %rdi
    leaq d2c(%rip), %rsi
    call hm_del
.LgridIlluminationnn:
    incl 40(%rsp)
    jmp .LgridIlluminationnl
.LgridIlluminationnld:
    incl 8(%rsp)
    jmp .LgridIlluminationql
.LgridIlluminationqld:
    movq 120(%rsp), %rax
    movl %r15d, (%rax)
    movq (%rsp), %rax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # hm_get(rdi=keytab, rsi=cnttab, rdx=key) -> eax
hm_get:
    movq %rdx, %rax
    movq $11400714819323198485, %rcx
    imulq %rcx, %rax
    shrq $46, %rax
.LgridIlluminationl:
    movq (%rdi,%rax,8), %rcx
    cmpq $-1, %rcx
    je .LgridIlluminationz
    cmpq %rdx, %rcx
    je .LgridIlluminationf
    incq %rax
    andq $262143, %rax
    jmp .LgridIlluminationl
.LgridIlluminationf:
    movl (%rsi,%rax,4), %eax
    ret
.LgridIlluminationz:
    xorl %eax, %eax
    ret
    # hm_add(rdi=keytab, rsi=cnttab, rdx=key)
hm_add:
    movq %rdx, %rax
    movq $11400714819323198485, %rcx
    imulq %rcx, %rax
    shrq $46, %rax
.LgridIlluminationl:
    movq (%rdi,%rax,8), %rcx
    cmpq $-1, %rcx
    je .LgridIlluminationn
    cmpq %rdx, %rcx
    je .LgridIlluminationh
    incq %rax
    andq $262143, %rax
    jmp .LgridIlluminationl
.LgridIlluminationn:
    movq %rdx, (%rdi,%rax,8)
    movl $1, (%rsi,%rax,4)
    ret
.LgridIlluminationh:
    incl (%rsi,%rax,4)
    ret
    # hm_del(rdi=keytab, rsi=cnttab, rdx=key)
hm_del:
    movq %rdx, %rax
    movq $11400714819323198485, %rcx
    imulq %rcx, %rax
    shrq $46, %rax
.LgridIlluminationl:
    movq (%rdi,%rax,8), %rcx
    cmpq $-1, %rcx
    je .LgridIlluminationz
    cmpq %rdx, %rcx
    je .LgridIlluminationd
    incq %rax
    andq $262143, %rax
    jmp .LgridIlluminationl
.LgridIlluminationd:
    decl (%rsi,%rax,4)
.LgridIlluminationz:
    ret
    .section .note.GNU-stack,"",@progbits

