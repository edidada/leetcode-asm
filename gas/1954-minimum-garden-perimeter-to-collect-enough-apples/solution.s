# LeetCode 1954. Minimum Garden Perimeter to Collect Enough Apples
# long long minimumPerimeter(long long neededApples)
# 边长为 n 的正方形内苹果总数为 2*n*(n+1)*(2n+1)。该值随 n 单调递增，
# 二分最小的 n，答案即周长 8*n。
#
# System V AMD64 ABI: rdi = neededApples, 返回值 rax

    .text
    .globl  minimumPerimeter
    .type   minimumPerimeter, @function
minimumPerimeter:
    movl    $1, %r8d                # lo
    movl    $1000000, %r9d          # hi
.Lmp_loop:
    cmpq    %r9, %r8
    jge     .Lmp_done
    movq    %r8, %rax
    addq    %r9, %rax
    shrq    $1, %rax                # mid

    leaq    1(%rax), %rcx
    movq    %rax, %rdx
    imulq   %rcx, %rdx              # mid*(mid+1)
    shlq    $1, %rdx                # 2*mid*(mid+1)
    leaq    1(%rax,%rax), %rcx      # 2*mid+1
    imulq   %rcx, %rdx              # apples

    cmpq    %rdi, %rdx
    jge     .Lmp_shrink
    leaq    1(%rax), %r8
    jmp     .Lmp_loop
.Lmp_shrink:
    movq    %rax, %r9
    jmp     .Lmp_loop

.Lmp_done:
    leaq    0(,%r8,8), %rax
    ret
    .size   minimumPerimeter, .-minimumPerimeter

    .section .note.GNU-stack,"",@progbits