# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1079. Letter Tile Possibilities
    # int numTilePossibilities(char* tiles)
    #
    # 统计每个字母的张数，然后回溯：每次选一张还有剩余的牌放在当前位，
    # 该选择本身算一个新序列（长度 1..n 都计入），再递归往后接。
    .bss
    .balign 4
lt_cnt:
    .zero 26 * 4
    .text
    .globl numTilePossibilities
numTilePossibilities:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    leaq lt_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $26, %ecx
    rep stosl
    leaq lt_cnt(%rip), %r8
.LnumTilePossibilitiescl:
    movzbl (%rbx), %eax
    testb %al, %al
    jz .LnumTilePossibilitiescld
    subl $65, %eax
    movslq %eax, %rax
    incl (%r8,%rax,4)
    incq %rbx
    jmp .LnumTilePossibilitiescl
.LnumTilePossibilitiescld:
    call lt_rec
    popq %r12
    popq %rbx
    ret
lt_rec:
    pushq %rbx
    pushq %r12
    pushq %r13
    subq $8, %rsp
    xorl %r12d, %r12d
    xorl %r13d, %r13d
.Llt_recl:
    cmpl $26, %r13d
    jge .Llt_recld
    leaq lt_cnt(%rip), %rax
    movslq %r13d, %rcx
    movl (%rax,%rcx,4), %edx
    testl %edx, %edx
    jle .Llt_recln
    decl (%rax,%rcx,4)
    call lt_rec
    leaq lt_cnt(%rip), %rcx
    movslq %r13d, %rdx
    incl (%rcx,%rdx,4)
    addl %eax, %r12d
    incl %r12d
.Llt_recln:
    incl %r13d
    jmp .Llt_recl
.Llt_recld:
    movl %r12d, %eax
    addq $8, %rsp
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

