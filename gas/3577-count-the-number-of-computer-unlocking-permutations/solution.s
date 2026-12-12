# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3577. Count the Number of Computer Unlocking Permutations
    # int countPermutations(int *complexity, int complexitySize)
    # 电脑 0 的密码已经解密。其余每台电脑 i 都必须满足
    # complexity[i] > complexity[0]，否则无法解锁，答案为 0。
    # 满足条件时，除 0 以外的 n-1 台电脑任意排列都合法，答案是 (n-1)!。
    #
    # System V AMD64 ABI: rdi = complexity, esi = complexitySize
    .text
    .globl countPermutations
countPermutations:
    movl (%rdi), %r8d  # complexity[0]
    movl $1, %eax
    movl $1, %ecx
    movl $1000000007, %r9d
.LcountPermutationsloop:
    cmpl %esi, %ecx
    jge .LcountPermutationsdone
    cmpl %r8d, (%rdi,%rcx,4)
    jle .LcountPermutationszero
    imulq %rcx, %rax
    xorl %edx, %edx
    divq %r9
    movq %rdx, %rax
    incl %ecx
    jmp .LcountPermutationsloop
.LcountPermutationsdone:
    ret
.LcountPermutationszero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

