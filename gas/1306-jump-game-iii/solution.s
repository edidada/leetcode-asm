# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1306. Jump Game III
    # bool canReach(int* arr, int arrSize, int start)
    #
    # 从 start 出发做 DFS，值为 0 即成功；visited 防止重复访问。
    .bss
    .balign 16
vis06:
    .zero 50000 * 4
stk06:
    .zero 50000 * 4
    .text
    .globl canReach
canReach:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq vis06(%rip), %r13
    leaq stk06(%rip), %r14
    xorl %ecx, %ecx
.LcanReachcl:
    cmpl %r12d, %ecx
    jge .LcanReachgo
    movl $0, (%r13,%rcx,4)
    incl %ecx
    jmp .LcanReachcl
.LcanReachgo:
    movl %edx, (%r14)
    movl $1, (%r13,%rdx,4)
    movl $1, %r8d  # 栈顶
.LcanReachlp:
    testl %r8d, %r8d
    jz .LcanReachno
    decl %r8d
    movl (%r14,%r8,4), %ecx
    movl (%rbx,%rcx,4), %eax
    testl %eax, %eax
    jz .LcanReachyes
    movl %ecx, %r9d
    addl %eax, %r9d  # +arr[i]
    movl %ecx, %r10d
    subl %eax, %r10d  # -arr[i]
    cmpl %r12d, %r9d
    jge .LcanReachn1
    cmpl $0, (%r13,%r9,4)
    jne .LcanReachn1
    movl $1, (%r13,%r9,4)
    movl %r9d, (%r14,%r8,4)
    incl %r8d
.LcanReachn1:
    testl %r10d, %r10d
    js .LcanReachlp
    cmpl $0, (%r13,%r10,4)
    jne .LcanReachlp
    movl $1, (%r13,%r10,4)
    movl %r10d, (%r14,%r8,4)
    incl %r8d
    jmp .LcanReachlp
.LcanReachyes:
    movl $1, %eax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.LcanReachno:
    xorl %eax, %eax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

