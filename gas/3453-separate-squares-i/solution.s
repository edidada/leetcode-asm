# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3453. Separate Squares I
    # double separateSquares(int** squares, int squaresSize, int* squaresColSize)
    #
    .text
    .globl separateSquares
separateSquares:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %r12
    movl %esi, %r13d
    xorl %r14d, %r14d
    movl $2147483647, %r8d
    xorl %r9d, %r9d
    xorl %ecx, %ecx
.LseparateSquarestl:
    cmpl %r13d, %ecx
    jge .LseparateSquarestd
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rax
    movl 4(%rax), %edx
    movl 8(%rax), %esi
    movslq %edx, %rdx
    movslq %esi, %rsi
    movq %rsi, %rax
    imulq %rsi, %rax
    addq %rax, %r14
    cmpl %r8d, %edx
    jge .LseparateSquaresn1
    movl %edx, %r8d
.LseparateSquaresn1:
    addl %esi, %edx
    cmpl %r9d, %edx
    jle .LseparateSquaresn2
    movl %edx, %r9d
.LseparateSquaresn2:
    incl %ecx
    jmp .LseparateSquarestl
.LseparateSquarestd:
    cvtsi2sdl %r8d, $xmm0
    cvtsi2sdl %r9d, $xmm1
    cvtsi2sdq %r14, $xmm4
    movl $2, %eax
    cvtsi2sdl %eax, $xmm5
    divsd $xmm5, $xmm4
    movl $200, %r15d
.LseparateSquaresbs:
    movapd $xmm0, $xmm2
    addsd $xmm1, $xmm2
    divsd $xmm5, $xmm2
    xorpd $xmm3, $xmm3
    xorl %ecx, %ecx
.LseparateSquaresal:
    cmpl %r13d, %ecx
    jge .LseparateSquaresald
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rax
    movl 4(%rax), %edx
    movl 8(%rax), %esi
    cvtsi2sdl %edx, $xmm6
    cvtsi2sdl %esi, $xmm7
    movapd $xmm2, $xmm8
    subsd $xmm6, $xmm8
    xorpd $xmm9, $xmm9
    comisd $xmm9, $xmm8
    jbe .LseparateSquaresskip
    comisd $xmm7, $xmm8
    jbe .LseparateSquareskeep
    movapd $xmm7, $xmm8
.LseparateSquareskeep:
    mulsd $xmm7, $xmm8
    addsd $xmm8, $xmm3
.LseparateSquaresskip:
    incl %ecx
    jmp .LseparateSquaresal
.LseparateSquaresald:
    comisd $xmm4, $xmm3
    jae .LseparateSquaresgohi
    movapd $xmm2, $xmm0
    jmp .LseparateSquaresnext
.LseparateSquaresgohi:
    movapd $xmm2, $xmm1
.LseparateSquaresnext:
    decl %r15d
    jnz .LseparateSquaresbs
    movapd $xmm1, $xmm0
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

