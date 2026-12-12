# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4078. Three Fibonacci Sum
    # bool threeFibonacciSum(int n)
    # F(k) + F(k+1) + F(k+2) = 2 * F(k+2)，因此 n 为偶数且 n/2 是（下标 >= 2 的）斐波那契数即可。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl threeFibonacciSum
threeFibonacciSum:
    testl $1, %edi
    jnz .LthreeFibonacciSumno
    movl %edi, %eax
    shrl $1, %eax  # target = n / 2
    testl %eax, %eax
    jz .LthreeFibonacciSumno
    movl $1, %ecx  # F(2)
    movl $2, %edx  # F(3)
.LthreeFibonacciSumloop:
    cmpl %ecx, %eax
    je .LthreeFibonacciSumyes
    cmpl %edx, %eax
    je .LthreeFibonacciSumyes
    cmpl %eax, %edx
    jg .LthreeFibonacciSumno
    leal (%rcx,%rdx,1), %r8d
    movl %edx, %ecx
    movl %r8d, %edx
    jmp .LthreeFibonacciSumloop
.LthreeFibonacciSumyes:
    movl $1, %eax
    ret
.LthreeFibonacciSumno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

