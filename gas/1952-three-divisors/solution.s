# LeetCode 1952. Three Divisors
# bool isThree(int n)
# 枚举 1..sqrt(n) 的因子，统计因子总个数，判断是否恰好为 3。
#
# System V AMD64 ABI: edi = n, 返回值 eax (0/1)

    .text
    .globl  isThree
    .type   isThree, @function
isThree:
    xorl    %r8d, %r8d              # 因子个数
    movl    $1, %ecx

.Lit_loop:
    movl    %ecx, %eax
    imull   %ecx, %eax              # i * i
    cmpl    %edi, %eax
    jg      .Lit_done
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %ecx                    # eax = n / i, edx = n % i
    testl   %edx, %edx
    jnz     .Lit_next

    movl    %ecx, %edx
    imull   %ecx, %edx
    cmpl    %edi, %edx
    je      .Lit_one                # i 等于 n/i，只算一个因子
    addl    $2, %r8d
    jmp     .Lit_next
.Lit_one:
    incl    %r8d
.Lit_next:
    incl    %ecx
    jmp     .Lit_loop

.Lit_done:
    xorl    %eax, %eax
    cmpl    $3, %r8d
    sete    %al
    ret
    .size   isThree, .-isThree

    .section .note.GNU-stack,"",@progbits