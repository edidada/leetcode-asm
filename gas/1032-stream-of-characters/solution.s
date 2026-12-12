# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1032. Stream of Characters
    # StreamChecker* streamCheckerCreate(char** words, int wordsSize)
    # bool streamCheckerQuery(StreamChecker* obj, char letter)
    # void streamCheckerFree(StreamChecker* obj)
    #
    # 把所有单词倒序插进一棵静态字典树；查询时从最近一个字符开始倒着走树，
    # 沿途任何一次命中词尾就说明刚到的字符补全了某个单词。
    .equ NODE_SZ, 104
    .equ MAX_NODE, 40001
    .equ BUF_MSK, 8191
    .bss
    .balign 8
sc_nodes:
    .zero 104 * 1
    .balign 4
sc_term:
    .zero 40001 * 4
sc_ncnt:
    .zero 1 * 4
sc_len:
    .zero 1 * 4
sc_pos:
    .zero 1 * 4
sc_max:
    .zero 1 * 4
sc_buf:
    .zero 8191 * 1
    .text
    .globl streamCheckerCreate
streamCheckerCreate:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl $2, sc_ncnt(%rip)
    movl $0, sc_len(%rip)
    movl $0, sc_pos(%rip)
    movl $0, sc_max(%rip)
    leaq sc_nodes(%rip), %rdi
    xorl %eax, %eax
    movl $4160104, %ecx
    rep stosb
    leaq sc_term(%rip), %rdi
    movl $40002, %ecx
    rep stosl
    xorl %r13d, %r13d
.LstreamCheckerCreatewl:
    cmpl %r12d, %r13d
    jge .LstreamCheckerCreatewld
    movq (%rbx,%r13,8), %r14
    xorl %ecx, %ecx
.LstreamCheckerCreatell:
    cmpb $0, (%r14,%rcx,1)
    je .LstreamCheckerCreatelld
    incl %ecx
    jmp .LstreamCheckerCreatell
.LstreamCheckerCreatelld:
    cmpl sc_max(%rip), %ecx
    jle .LstreamCheckerCreateml
    movl %ecx, sc_max(%rip)
.LstreamCheckerCreateml:
    movl $1, %r15d
    decl %ecx
.LstreamCheckerCreatekl:
    testl %ecx, %ecx
    js .LstreamCheckerCreatekld
    movzbl (%r14,%rcx,1), %edx
    subl $97, %edx
    movq %r15, %rax
    decq %rax
    imulq $104, %rax, %rax
    leaq sc_nodes(%rip), %r8
    addq %rax, %r8
    movl (%r8,%rdx,4), %eax
    testl %eax, %eax
    jnz .LstreamCheckerCreatehave
    movl sc_ncnt(%rip), %eax
    incl sc_ncnt(%rip)
    cmpl $40001, %eax
    jge .LstreamCheckerCreatehave
    movq %rax, %r9
    decq %r9
    imulq $104, %r9, %r9
    leaq sc_nodes(%rip), %r10
    addq %r9, %r10
    xorl %r11d, %r11d
.LstreamCheckerCreateclr:
    cmpl $26, %r11d
    jge .LstreamCheckerCreateclrd
    movl $0, (%r10,%r11,4)
    incl %r11d
    jmp .LstreamCheckerCreateclr
.LstreamCheckerCreateclrd:
    leaq sc_term(%rip), %r11
    movl $0, (%r11,%rax,4)
    movl %eax, (%r8,%rdx,4)
.LstreamCheckerCreatehave:
    movl %eax, %r15d
    decl %ecx
    jmp .LstreamCheckerCreatekl
.LstreamCheckerCreatekld:
    leaq sc_term(%rip), %r11
    movl $1, (%r11,%r15,4)
    incl %r13d
    jmp .LstreamCheckerCreatewl
.LstreamCheckerCreatewld:
    movl $8, %edi
    call malloc@PLT
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .globl streamCheckerQuery
streamCheckerQuery:
    movl sc_pos(%rip), %eax
    leaq sc_buf(%rip), %r10
    movb %sil, (%r10,%rax,1)
    incl %eax
    andl $8191, %eax
    movl %eax, sc_pos(%rip)
    movl sc_len(%rip), %eax
    incl %eax
    cmpl sc_max(%rip), %eax
    jle .LstreamCheckerQueryok
    movl sc_max(%rip), %eax
.LstreamCheckerQueryok:
    movl %eax, sc_len(%rip)
    movl $1, %r8d
    xorl %ecx, %ecx
.LstreamCheckerQueryw:
    cmpl sc_len(%rip), %ecx
    jge .LstreamCheckerQueryf
    movl sc_pos(%rip), %eax
    subl $1, %eax
    subl %ecx, %eax
    andl $8191, %eax
    leaq sc_buf(%rip), %r10
    movzbl (%r10,%rax,1), %edx
    subl $97, %edx
    js .LstreamCheckerQueryf
    cmpl $25, %edx
    jg .LstreamCheckerQueryf
    movq %r8, %rax
    decq %rax
    imulq $104, %rax, %rax
    leaq sc_nodes(%rip), %r9
    addq %rax, %r9
    movl (%r9,%rdx,4), %r8d
    testl %r8d, %r8d
    jz .LstreamCheckerQueryf
    leaq sc_term(%rip), %r9
    movl (%r9,%r8,4), %eax
    testl %eax, %eax
    jnz .LstreamCheckerQueryt
    incl %ecx
    jmp .LstreamCheckerQueryw
.LstreamCheckerQueryt:
    movl $1, %eax
    ret
.LstreamCheckerQueryf:
    xorl %eax, %eax
    ret
    .globl streamCheckerFree
streamCheckerFree:
    jmp free wrt ..LstreamCheckerFreeplt
    .section .note.GNU-stack,"",@progbits

