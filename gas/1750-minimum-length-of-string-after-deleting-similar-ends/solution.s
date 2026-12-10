# LeetCode 1750. Minimum Length of String After Deleting Similar Ends
# int minimumLength(char *s)
# 双指针从两端删除相同字符，直到两端字符不同或指针相遇。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimumLength
    .type   minimumLength, @function
minimumLength:
    xorl    %ecx, %ecx
.Lml_length_loop:
    cmpb    $0, (%rdi,%rcx)
    je      .Lml_length_done
    incl    %ecx
    jmp     .Lml_length_loop

.Lml_length_done:
    decl    %ecx                    # right = length - 1
    xorl    %eax, %eax              # left = 0

.Lml_outer:
    cmpl    %ecx, %eax
    jge     .Lml_finish
    movb    (%rdi,%rax), %dl
    cmpb    (%rdi,%rcx), %dl
    jne     .Lml_finish

.Lml_delete_left:
    cmpl    %ecx, %eax
    jg      .Lml_delete_right
    cmpb    %dl, (%rdi,%rax)
    jne     .Lml_delete_right
    incl    %eax
    jmp     .Lml_delete_left

.Lml_delete_right:
    cmpl    %ecx, %eax
    jg      .Lml_outer
    cmpb    %dl, (%rdi,%rcx)
    jne     .Lml_outer
    decl    %ecx
    jmp     .Lml_delete_right

.Lml_finish:
    cmpl    %ecx, %eax
    jg      .Lml_empty
    subl    %eax, %ecx
    leal    1(%rcx), %eax
    ret

.Lml_empty:
    xorl    %eax, %eax
    ret
    .size   minimumLength, .-minimumLength

    .section .note.GNU-stack,"",@progbits