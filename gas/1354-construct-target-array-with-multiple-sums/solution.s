# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1354. Construct Target Array With Multiple Sums
    # bool isPossible(int* target, int targetSize)
    #
    # 反向模拟：每次把当前最大值还原成 max - (sum - max)，
    # 用除法一次跳过多轮，避免超时。
    .bss
    .balign 16
hp54:
    .zero 100002 * 8
    .text
    .globl isPossible
isPossible:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    cmpl $1, %r12d
    jne .LisPossiblemulti
    xorl %eax, %eax
    cmpl $1, (%rbx)
    sete %al
    jmp .LisPossibleret
.LisPossiblemulti:
    leaq hp54(%rip), %r8
    xorq %r13, %r13  # sum
    xorl %ecx, %ecx
.LisPossibleld:
    cmpl %r12d, %ecx
    jge .LisPossibleldd
    movslq (%rbx,%rcx,4), %rax
    movq %rax, (%r8,%rcx,8)
    addq %rax, %r13
    incl %ecx
    jmp .LisPossibleld
.LisPossibleldd:
    # 建大顶堆
    movl %r12d, %r14d
    shrl $1, %r14d
.LisPossiblebh:
    testl %r14d, %r14d
    jz .LisPossiblebhd
    decl %r14d
    movq (%r8,%r14,8), %r15
    movl %r14d, %edx
.LisPossiblesu:
    leal (%rdx,%rdx,1), %esi
    incl %esi
    cmpl %r12d, %esi
    jge .LisPossiblesud
    movl %esi, %edi
    incl %edi
    cmpl %r12d, %edi
    jge .LisPossiblesuc
    movq (%r8,%rdi,8), %rax
    cmpq (%r8,%rsi,8), %rax
    jle .LisPossiblesuc
    movl %edi, %esi
.LisPossiblesuc:
    cmpq %r15, (%r8,%rsi,8)
    jle .LisPossiblesud
    movq (%r8,%rsi,8), %rax
    movq %rax, (%r8,%rdx,8)
    movl %esi, %edx
    jmp .LisPossiblesu
.LisPossiblesud:
    movq %r15, (%r8,%rdx,8)
    jmp .LisPossiblebh
.LisPossiblebhd:
.LisPossibleloop:
    movq (%r8), %r15  # max
    cmpq $1, %r15
    jle .LisPossibleyes
    movq %r13, %r9
    subq %r15, %r9  # rest
    testq %r9, %r9
    jle .LisPossibleno
    cmpq %r9, %r15
    jle .LisPossibleno
    # k = (max-1)/rest
    movq %r15, %rax
    decq %rax
    xorl %edx, %edx
    divq %r9
    imulq %r9, %rax
    subq %rax, %r13
    subq %rax, %r15  # 新的 max
    # 替换堆顶并下沉
    movq %r15, (%r8)
    xorl %edx, %edx
.LisPossiblesd:
    leal (%rdx,%rdx,1), %esi
    incl %esi
    cmpl %r12d, %esi
    jge .LisPossiblesdd
    movl %esi, %edi
    incl %edi
    cmpl %r12d, %edi
    jge .LisPossiblesdc
    movq (%r8,%rdi,8), %rax
    cmpq (%r8,%rsi,8), %rax
    jle .LisPossiblesdc
    movl %edi, %esi
.LisPossiblesdc:
    cmpq %r15, (%r8,%rsi,8)
    jle .LisPossiblesdd
    movq (%r8,%rsi,8), %rax
    movq %rax, (%r8,%rdx,8)
    movl %esi, %edx
    jmp .LisPossiblesd
.LisPossiblesdd:
    movq %r15, (%r8,%rdx,8)
    jmp .LisPossibleloop
.LisPossibleyes:
    movl $1, %eax
    jmp .LisPossibleret
.LisPossibleno:
    xorl %eax, %eax
.LisPossibleret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

