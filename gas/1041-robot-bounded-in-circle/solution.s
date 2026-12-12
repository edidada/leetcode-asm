# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1041. Robot Bounded In Circle
    # bool isRobotBounded(char* instructions)
    #
    # 走完一遍后：若回到原点，或朝向不再是初始的正北，则轨迹被限制在圈里；
    # 仍朝北且不在原点则每轮都朝同方向平移，不收敛。
    .text
    .globl isRobotBounded
isRobotBounded:
    pushq %rbx
    pushq %r12
    pushq %r13
    movq %rdi, %rbx
    xorl %r8d, %r8d
.LisRobotBoundedpass:
    movq %rbx, %rcx
    xorl %r12d, %r12d
    xorl %r13d, %r13d
.LisRobotBoundedch:
    movzbl (%rcx), %eax
    testb %al, %al
    jz .LisRobotBoundedpdone
    incq %rcx
    cmpb $71, %al
    je .LisRobotBoundedg
    cmpb $76, %al
    je .LisRobotBoundedl
    incl %r8d
    andl $3, %r8d
    jmp .LisRobotBoundedch
.LisRobotBoundedl:
    decl %r8d
    andl $3, %r8d
    jmp .LisRobotBoundedch
.LisRobotBoundedg:
    testl %r8d, %r8d
    jz .LisRobotBoundedgn
    cmpl $1, %r8d
    je .LisRobotBoundedge
    cmpl $2, %r8d
    je .LisRobotBoundedgs
    decl %r12d
    jmp .LisRobotBoundedch
.LisRobotBoundedgn:
    incl %r13d
    jmp .LisRobotBoundedch
.LisRobotBoundedge:
    incl %r12d
    jmp .LisRobotBoundedch
.LisRobotBoundedgs:
    decl %r13d
    jmp .LisRobotBoundedch
.LisRobotBoundedpdone:
    testl %r12d, %r12d
    jne .LisRobotBoundednotorigin
    testl %r13d, %r13d
    jne .LisRobotBoundednotorigin
    movl $1, %eax
    jmp .LisRobotBoundedout
.LisRobotBoundednotorigin:
    testl %r8d, %r8d
    jz .LisRobotBoundedno
    movl $1, %eax
    jmp .LisRobotBoundedout
.LisRobotBoundedno:
    xorl %eax, %eax
.LisRobotBoundedout:
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

