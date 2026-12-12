# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3270. Find the Key of the Numbers
    # int generateKey(int num1, int num2, int num3)
    # 把三个数都视为 4 位（不足补 0），key 的每一位是三个数该位的最小值。
    #
    # System V AMD64 ABI: edi = num1, esi = num2, edx = num3, 返回值 eax
    .text
    .globl generateKey
generateKey:
    movl %edx, %r10d  # num3
    movl %esi, %r11d  # num2
    xorl %r9d, %r9d  # key
    movl $1, %r8d  # place value
    movl $4, %ecx  # four digit positions
    pushq %rbx
.LgenerateKeyloop:
    movl %edi, %eax
    xorl %edx, %edx
    movl $10, %esi
    divl %esi
    movl %eax, %edi  # num1 /= 10
    movl %edx, %ebx  # min = num1 % 10
    movl %r11d, %eax
    xorl %edx, %edx
    divl %esi
    movl %eax, %r11d  # num2 /= 10
    cmpl %ebx, %edx
    jge .LgenerateKeymin2_done
    movl %edx, %ebx
.LgenerateKeymin2_done:
    movl %r10d, %eax
    xorl %edx, %edx
    divl %esi
    movl %eax, %r10d  # num3 /= 10
    cmpl %ebx, %edx
    jge .LgenerateKeymin3_done
    movl %edx, %ebx
.LgenerateKeymin3_done:
    imull %r8d, %ebx
    addl %ebx, %r9d
    imull $10, %r8d
    decl %ecx
    jnz .LgenerateKeyloop
    movl %r9d, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

