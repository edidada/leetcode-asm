# LeetCode 2229. Check if an Array Is Consecutive
# bool isConsecutive(int *nums, int numsSize)
# 复制并排序，然后判断每个相邻元素是否恰好相差 1（这样同时保证了无重复）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize，返回值 al

    .text
    .globl  isConsecutive
    .type   isConsecutive, @function
isConsecutive:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    leaq    ic_copy(%rip), %rbx
    movl    %esi, %r12d
    xorl    %ecx, %ecx
.Lic_copy:
    cmpl    %r12d, %ecx
    jge     .Lic_copied
    movl    (%rdi,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lic_copy

.Lic_copied:
    movq    %rbx, %rdi
    movl    %r12d, %esi
    call    .Lhsort

    movl    $1, %eax
    movl    $1, %ecx
.Lic_check:
    cmpl    %r12d, %ecx
    jge     .Lic_done
    movl    -4(%rbx,%rcx,4), %r8d
    incl    %r8d
    cmpl    %r8d, (%rbx,%rcx,4)
    jne     .Lic_false
    incl    %ecx
    jmp     .Lic_check

.Lic_false:
    xorl    %eax, %eax
.Lic_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   isConsecutive, .-isConsecutive

# void hsort(int *a, int n)：原地堆排序（升序）
.Lhsort:
    cmpl    $2, %esi
    jl      .Lh_ret

    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lh_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lsift
    decl    %r13d
    jns     .Lh_build

    movl    %r12d, %r13d
    decl    %r13d
.Lh_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lsift
    decl    %r13d
    jnz     .Lh_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lh_ret:
    ret

# void sift(int *a, int start, int end)：大顶堆下沉，end 为开区间
.Lsift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Ls_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Ls_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Ls_no_right
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %r10d, (%rdi,%r9,4)
    jle     .Ls_no_right
    movl    %r9d, %ecx
.Ls_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Ls_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Ls_loop
.Ls_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
ic_copy:
    .zero   400000

    .section .note.GNU-stack,"",@progbits