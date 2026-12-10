# LeetCode 1700. Number of Students Unable to Eat Lunch
# int countStudents(int *students, int studentsSize,
#                   int *sandwiches, int sandwichesSize)
# 用计数模拟：分别统计偏好 0 和 1 的学生人数，按三明治顺序消耗；
# 当队首三明治无人接受时停止。
#
# System V AMD64 ABI: rdi = students, esi = studentsSize,
#                     rdx = sandwiches, ecx = sandwichesSize

    .text
    .globl  countStudents
    .type   countStudents, @function
countStudents:
    xorl    %r8d, %r8d              # preference 0 count
    xorl    %r9d, %r9d              # preference 1 count
    xorl    %r10d, %r10d            # i = 0

.Lcs_count:
    cmpl    %esi, %r10d
    jge     .Lcs_serve
    cmpl    $0, (%rdi,%r10,4)
    jne     .Lcs_one
    incl    %r8d
    jmp     .Lcs_count_next
.Lcs_one:
    incl    %r9d
.Lcs_count_next:
    incl    %r10d
    jmp     .Lcs_count

.Lcs_serve:
    xorl    %r10d, %r10d            # sandwich index
.Lcs_serve_loop:
    cmpl    %ecx, %r10d
    jge     .Lcs_done
    movl    (%rdx,%r10,4), %r11d
    testl   %r11d, %r11d
    jnz     .Lcs_serve_one
    testl   %r8d, %r8d
    jz      .Lcs_done
    decl    %r8d
    jmp     .Lcs_serve_next
.Lcs_serve_one:
    testl   %r9d, %r9d
    jz      .Lcs_done
    decl    %r9d
.Lcs_serve_next:
    incl    %r10d
    jmp     .Lcs_serve_loop

.Lcs_done:
    movl    %r8d, %eax
    addl    %r9d, %eax
    ret
    .size   countStudents, .-countStudents

    .section .note.GNU-stack,"",@progbits