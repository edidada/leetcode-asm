# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1298. Maximum Candies You Can Get from Boxes
    # int maxCandies(int** status, int statusSize, int* candies, int candiesSize,
    #                int** keys, int keysSize, int* keysColSize,
    #                int** containedBoxes, int containedSize, int* containedColSize,
    #                int* initialBoxes, int initialSize)
    #
    # 反复扫描：手里有盒子（haveBox）且（本身开着 status=1 或有钥匙 unlocked）就打开，
    # 打开后累加糖果、拿到钥匙和里面的盒子，直到一轮没有任何进展。
    .bss
    .balign 16
arr98:
    .zero 3000 * 4
    .text
    .globl maxCandies
maxCandies:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $96, %rsp
    movq %rdi, (%rsp)  # status
    movq %rsi, 8(%rsp)  # n
    movq %rdx, 16(%rsp)  # candies
    movq %r8, 24(%rsp)  # keys
    movq 16(%rbp), %rax
    movq %rax, 32(%rsp)  # keysColSize
    movq 24(%rbp), %rax
    movq %rax, 40(%rsp)  # containedBoxes
    movq 40(%rbp), %rax
    movq %rax, 48(%rsp)  # containedColSize
    movq 48(%rbp), %rax
    movq %rax, 56(%rsp)  # initialBoxes
    movl 56(%rbp), %eax
    movl %eax, 64(%rsp)  # initialSize
    movq $0, 72(%rsp)  # sum
    leaq arr98(%rip), %r15
    movq %r15, %rdi
    movl $3000, %ecx
    xorl %eax, %eax
    rep stosl
    # 初始盒子
    movq 56(%rsp), %rsi
    movl 64(%rsp), %ecx
    xorl %edx, %edx
.LmaxCandiesib:
    cmpl %ecx, %edx
    jge .LmaxCandiesouter
    movl (%rsi,%rdx,4), %eax
    movl $1, (%r15,%rax,4)  # haveBox
    incl %edx
    jmp .LmaxCandiesib
.LmaxCandiesouter:
    xorl %r11d, %r11d  # progress
    xorl %ecx, %ecx  # b
.LmaxCandiesbl:
    cmpl 8(%rsp), %ecx
    jge .LmaxCandiesblend
    cmpl $0, (%r15,%rcx,4)
    je .LmaxCandiesnext
    cmpl $0, 8000(%r15,%rcx,4)
    jne .LmaxCandiesnext
    movq (%rsp), %r8
    movq (%r8,%rcx,8), %r8
    cmpl $1, (%r8)
    je .LmaxCandiestake
    cmpl $0, 4000(%r15,%rcx,4)
    je .LmaxCandiesnext
.LmaxCandiestake:
    movl $1, 8000(%r15,%rcx,4)
    movl $1, %r11d
    movq 16(%rsp), %r8
    movslq %ecx, %rax
    movl (%r8,%rax,4), %r9d
    movslq %r9d, %r9
    addq %r9, 72(%rsp)
    # 钥匙
    movq 24(%rsp), %r8
    movslq %ecx, %rax
    movq (%r8,%rax,8), %rdx
    movq 32(%rsp), %r9
    movl (%r9,%rax,4), %r10d
    xorl %esi, %esi
.LmaxCandiesk:
    cmpl %r10d, %esi
    jge .LmaxCandieskd
    movl (%rdx,%rsi,4), %edi
    movl $1, 4000(%r15,%rdi,4)
    movl $1, (%r15,%rdi,4)
    incl %esi
    jmp .LmaxCandiesk
.LmaxCandieskd:
    # 盒子里面
    movq 40(%rsp), %r8
    movslq %ecx, %rax
    movq (%r8,%rax,8), %rdx
    movq 48(%rsp), %r9
    movl (%r9,%rax,4), %r10d
    xorl %esi, %esi
.LmaxCandiesc:
    cmpl %r10d, %esi
    jge .LmaxCandiesnext
    movl (%rdx,%rsi,4), %edi
    movl $1, (%r15,%rdi,4)
    incl %esi
    jmp .LmaxCandiesc
.LmaxCandiesnext:
    incl %ecx
    jmp .LmaxCandiesbl
.LmaxCandiesblend:
    testl %r11d, %r11d
    jnz .LmaxCandiesouter
    movq 72(%rsp), %rax
    addq $96, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

