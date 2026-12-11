# LeetCode 2268. Minimum Number of Keypresses
# int minimumKeypresses(char *s)
# 统计每个字母的出现次数，按频率从大到小排序。前 9 个字母放在第一层，
# 只需按一次；接下来的 9 个需要按两次，依此类推。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minimumKeypresses
    .type   minimumKeypresses, @function
minimumKeypresses:
    pushq   %rbx
    leaq    mk_cnt(%rip), %rbx

    movl    $26, %ecx
.Lmk_clear:
    decl    %ecx
    movl    $0, (%rbx,%rcx,4)
    testl   %ecx, %ecx
    jnz     .Lmk_clear

    xorl    %ecx, %ecx
.Lmk_count:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lmk_sort
    subl    $97, %eax               # 'a'
    incl    (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lmk_count

.Lmk_sort:
    # 插入排序，按频率降序
    movl    $1, %ecx
.Lmk_outer:
    cmpl    $26, %ecx
    jge     .Lmk_sum
    movl    (%rbx,%rcx,4), %eax
    movl    %ecx, %edx
    decl    %edx
.Lmk_inner:
    cmpl    $0, %edx
    jl      .Lmk_place
    movl    (%rbx,%rdx,4), %r8d
    cmpl    %eax, %r8d
    jge     .Lmk_place
    movl    %r8d, 4(%rbx,%rdx,4)
    decl    %edx
    jmp     .Lmk_inner
.Lmk_place:
    movl    %eax, 4(%rbx,%rdx,4)
    incl    %ecx
    jmp     .Lmk_outer

.Lmk_sum:
    xorl    %r9d, %r9d              # answer
    xorl    %ecx, %ecx
.Lmk_sum_loop:
    cmpl    $26, %ecx
    jge     .Lmk_done
    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $9, %r8d
    divl    %r8d                    # eax = ecx / 9
    incl    %eax                    # 按键次数
    movl    (%rbx,%rcx,4), %edx
    imull   %edx, %eax
    addl    %eax, %r9d
    incl    %ecx
    jmp     .Lmk_sum_loop

.Lmk_done:
    movl    %r9d, %eax
    popq    %rbx
    ret
    .size   minimumKeypresses, .-minimumKeypresses

    .bss
    .align  4
mk_cnt:
    .zero   104

    .section .note.GNU-stack,"",@progbits