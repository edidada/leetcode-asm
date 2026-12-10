# LeetCode 605. Can Place Flowers
# bool canPlaceFlowers(int *flowerbed, int flowerbedSize, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = flowerbed, esi = size, edx = n
# 贪心：当前位置与左右相邻都为空就种花

    .text
    .globl  canPlaceFlowers
    .type   canPlaceFlowers, @function
canPlaceFlowers:
    movl    %edx, %eax              # 剩余待种数量
    testl   %eax, %eax
    jle     .Lcpf_true
    xorl    %ecx, %ecx
.Lcpf_loop:
    cmpl    %esi, %ecx
    jge     .Lcpf_done
    cmpl    $0, (%rdi,%rcx,4)
    jne     .Lcpf_next
    testl   %ecx, %ecx
    jz      .Lcpf_check_right
    cmpl    $0, -4(%rdi,%rcx,4)     # 左侧必须为空
    jne     .Lcpf_next
.Lcpf_check_right:
    leal    1(%rcx), %r9d
    cmpl    %esi, %r9d
    jge     .Lcpf_plant
    cmpl    $0, 4(%rdi,%rcx,4)      # 右侧必须为空
    jne     .Lcpf_next
.Lcpf_plant:
    movl    $1, (%rdi,%rcx,4)
    decl    %eax
    jle     .Lcpf_true
.Lcpf_next:
    incl    %ecx
    jmp     .Lcpf_loop
.Lcpf_done:
    testl   %eax, %eax
    setle   %al
    movzbl  %al, %eax
    ret
.Lcpf_true:
    movl    $1, %eax
    ret
    .size   canPlaceFlowers, .-canPlaceFlowers

    .section .note.GNU-stack,"",@progbits