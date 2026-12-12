# LeetCode 3186. Maximum Total Damage With Spell Casting
# long long maximumTotalDamage(int *power, int powerSize)
# 排序后把相同伤害值合并成一组，再做 DP。
# 若选择当前组伤害 x，则所有伤害为 x-2..x+2 的组都不能选，
# 因此转移时只取伤害 <= x-3 的组的最大 dp。
#
# System V AMD64 ABI: rdi = power, esi = powerSize, 返回值 rax

    .text
    .globl  maximumTotalDamage
    .type   maximumTotalDamage, @function
maximumTotalDamage:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movl    %esi, %r13d
    testl   %r13d, %r13d
    jle     .Lmd_zero

    # 清空静态缓冲区
    leaq    md_arr(%rip), %rdi
    movl    $100000, %ecx
    xorl    %eax, %eax
    cld
    rep stosl
    leaq    md_vals(%rip), %rdi
    movl    $100000, %ecx
    xorl    %eax, %eax
    rep stosl
    leaq    md_dp(%rip), %rdi
    movl    $200000, %ecx
    xorl    %eax, %eax
    rep stosl

    # 复制输入并排序
    leaq    md_arr(%rip), %rbx
    xorl    %ecx, %ecx
.Lmd_copy:
    cmpl    %r13d, %ecx
    jge     .Lmd_sort
    movl    (%r12,%rcx,4), %eax
    movl    %eax, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lmd_copy
.Lmd_sort:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    call    .Lhs_sort

    leaq    md_vals(%rip), %r14
    leaq    md_dp(%rip), %r15
    xorl    %r8d, %r8d              # i
    xorl    %r9d, %r9d              # 组号 g
    xorl    %r10d, %r10d            # 已加入可选集合的组指针
    xorl    %r11d, %r11d            # eligible = 最大 dp
    xorl    %ebp, %ebp              # prev_dp

.Lmd_group_loop:
    cmpl    %r13d, %r8d
    jge     .Lmd_done
    movl    (%rbx,%r8,4), %esi      # 当前组伤害值 v
    xorl    %eax, %eax              # 当前组伤害总和
.Lmd_inner:
    cmpl    %r13d, %r8d
    jge     .Lmd_group_end
    movl    (%rbx,%r8,4), %edx
    cmpl    %esi, %edx
    jne     .Lmd_group_end
    addq    %rdx, %rax
    incl    %r8d
    jmp     .Lmd_inner
.Lmd_group_end:
    movl    %esi, (%r14,%r9,4)
.Lmd_advance:
    cmpl    %r9d, %r10d
    jge     .Lmd_advance_done
    movl    (%r14,%r10,4), %ecx
    movl    %esi, %edx
    subl    $2, %edx
    cmpl    %edx, %ecx
    jge     .Lmd_advance_done
    movq    (%r15,%r10,8), %rdx
    cmpq    %r11, %rdx
    cmovgq  %rdx, %r11
    incl    %r10d
    jmp     .Lmd_advance
.Lmd_advance_done:
    leaq    (%rax,%r11), %rdx
    cmpq    %rbp, %rdx
    cmovlq  %rbp, %rdx
    movq    %rdx, (%r15,%r9,8)
    movq    %rdx, %rbp
    incl    %r9d
    jmp     .Lmd_group_loop

.Lmd_done:
    movq    %rbp, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Lmd_zero:
    xorl    %eax, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maximumTotalDamage, .-maximumTotalDamage

# 堆排序：升序排列 int 数组
# rdi = base, esi = n
.Lhs_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    movl    %r12d, %r13d
    shrl    $1, %r13d
.Lhs_build:
    testl   %r13d, %r13d
    jz      .Lhs_extract_init
    decl    %r13d
    movq    %rbx, %rdi
    movl    %r12d, %esi
    movl    %r13d, %edx
    call    .Lhs_sift
    jmp     .Lhs_build
.Lhs_extract_init:
    movl    %r12d, %r13d
    decl    %r13d
.Lhs_extract:
    cmpl    $0, %r13d
    jle     .Lhs_hdone
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lhs_sift
    decl    %r13d
    jmp     .Lhs_extract
.Lhs_hdone:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lhs_sift:
    movl    %edx, %r8d
.Lhs_sloop:
    movl    %r8d, %r9d
    addl    %r9d, %r9d
    incl    %r9d
    cmpl    %esi, %r9d
    jge     .Lhs_sret
    movl    %r9d, %r10d
    movl    %r9d, %r11d
    incl    %r11d
    cmpl    %esi, %r11d
    jge     .Lhs_cmp
    movl    (%rdi,%r11,4), %eax
    cmpl    (%rdi,%r9,4), %eax
    jle     .Lhs_cmp
    movl    %r11d, %r10d
.Lhs_cmp:
    movl    (%rdi,%r10,4), %eax
    cmpl    (%rdi,%r8,4), %eax
    jle     .Lhs_sret
    movl    (%rdi,%r8,4), %ecx
    movl    %eax, (%rdi,%r8,4)
    movl    %ecx, (%rdi,%r10,4)
    movl    %r10d, %r8d
    jmp     .Lhs_sloop
.Lhs_sret:
    ret

    .bss
    .align  8
md_arr:
    .zero   400000
md_vals:
    .zero   400000
md_dp:
    .zero   800000

    .section .note.GNU-stack,"",@progbits