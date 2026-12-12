# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1458. Max Dot Product of Two Subsequences
    # int maxDotProduct(int* nums1, int nums1Size, int* nums2, int nums2Size)
    #
    # dp[i][j] = max(dp[i-1][j], dp[i][j-1], max(dp[i-1][j-1],0) + a[i]*b[j])
    .bss
dp58:
    .zero 255025 * 4
    .text
    .globl maxDotProduct
maxDotProduct:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # nums1
    movl %esi, %r12d  # n1
    movq %rdx, %r13  # nums2
    movl %ecx, %r14d  # n2
    leaq dp58(%rip), %r15
    movl $505, %r11d  # 行宽
    xorl %ecx, %ecx
.LmaxDotProductil:
    cmpl %r12d, %ecx
    jge .LmaxDotProductild
    xorl %edx, %edx
.LmaxDotProductjl:
    cmpl %r14d, %edx
    jge .LmaxDotProductjld
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    movslq %edx, %rsi
    imull (%r13,%rsi,4), %eax  # p
    movl %eax, %r8d
    movl $2147483648, %r9d
    testl %ecx, %ecx
    jz .LmaxDotProductno_up
    movl %ecx, %eax
    decl %eax
    imull %r11d, %eax
    addl %edx, %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %r9d
.LmaxDotProductno_up:
    testl %edx, %edx
    jz .LmaxDotProductno_left
    movl %ecx, %eax
    imull %r11d, %eax
    addl %edx, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    cmpl %r9d, %eax
    jle .LmaxDotProductno_left
    movl %eax, %r9d
.LmaxDotProductno_left:
    testl %ecx, %ecx
    jz .LmaxDotProductdiag_done
    testl %edx, %edx
    jz .LmaxDotProductdiag_done
    movl %ecx, %eax
    decl %eax
    imull %r11d, %eax
    addl %edx, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    testl %eax, %eax
    jle .LmaxDotProductdiag_done
    addl %r8d, %eax
    movl %eax, %r8d
.LmaxDotProductdiag_done:
    cmpl %r9d, %r8d
    jle .LmaxDotProductstore
    movl %r8d, %r9d
.LmaxDotProductstore:
    movl %ecx, %eax
    imull %r11d, %eax
    addl %edx, %eax
    movslq %eax, %rax
    movl %r9d, (%r15,%rax,4)
    incl %edx
    jmp .LmaxDotProductjl
.LmaxDotProductjld:
    incl %ecx
    jmp .LmaxDotProductil
.LmaxDotProductild:
    movl %r12d, %eax
    decl %eax
    imull %r11d, %eax
    addl %r14d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r15,%rax,4), %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

