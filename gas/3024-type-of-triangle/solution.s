# LeetCode 3024. Type of Triangle
# char *triangleType(int *nums, int numsSize)
# 升序排序三条边，先判断能否构成三角形，再按相等关系判断类型。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 rax

    .text
    .globl  triangleType
    .type   triangleType, @function
triangleType:
    subq    $8, %rsp
    call    .Lsort_i32
    addq    $8, %rsp

    movl    (%rdi), %eax
    movl    4(%rdi), %ecx
    movl    8(%rdi), %edx

    movl    %eax, %r8d
    addl    %ecx, %r8d
    cmpl    %edx, %r8d
    jle     .Ltt_none

    cmpl    %ecx, %eax
    jne     .Ltt_check_ac
    cmpl    %edx, %ecx
    je      .Ltt_equilateral
    jmp     .Ltt_isosceles

.Ltt_check_ac:
    cmpl    %edx, %eax
    je      .Ltt_isosceles
    cmpl    %edx, %ecx
    je      .Ltt_isosceles
    jmp     .Ltt_scalene

.Ltt_equilateral:
    leaq    equilateral_str(%rip), %rax
    ret
.Ltt_isosceles:
    leaq    isosceles_str(%rip), %rax
    ret
.Ltt_scalene:
    leaq    scalene_str(%rip), %rax
    ret
.Ltt_none:
    leaq    none_str(%rip), %rax
    ret
    .size   triangleType, .-triangleType

# 插入排序：rdi = 数组, esi = 长度，按升序原地排序
.Lsort_i32:
    movl    $1, %ecx
.Lsi_outer:
    cmpl    %esi, %ecx
    jge     .Lsi_done
    movl    (%rdi,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lsi_inner:
    cmpl    $0, %edx
    jl      .Lsi_place
    movl    (%rdi,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jle     .Lsi_place
    movl    %r8d, 4(%rdi,%rdx,4)
    decl    %edx
    jmp     .Lsi_inner
.Lsi_place:
    leal    1(%rdx), %r9d
    movl    %eax, (%rdi,%r9,4)
    incl    %ecx
    jmp     .Lsi_outer
.Lsi_done:
    ret

    .section .rodata
none_str:
    .asciz  "none"
equilateral_str:
    .asciz  "equilateral"
isosceles_str:
    .asciz  "isosceles"
scalene_str:
    .asciz  "scalene"

    .section .note.GNU-stack,"",@progbits