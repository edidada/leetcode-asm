# LeetCode 2491. Divide Players Into Teams of Equal Skill
# long long dividePlayers(int *skill, int skillSize)
# 将技能值排序，首尾配对。若每对和都等于 skill[0] + skill[n-1]，
# 则答案为各对乘积之和；否则返回 -1。
#
# System V AMD64 ABI: rdi = skill, esi = skillSize, 返回值 rax

    .text
    .globl  dividePlayers
    .type   dividePlayers, @function
dividePlayers:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # skill
    movl    %esi, %r13d             # n
    testb   $1, %r13b
    jnz     .Ldp_bad

    # 归并排序
    movq    %r12, %rdi
    leaq    dp_scratch(%rip), %rsi
    movl    %r13d, %edx
    call    .Ldsort
    movq    %rax, %r12              # 有序数组

    movl    %r13d, %eax
    decl    %eax
    movl    (%r12), %ebx
    addl    (%r12,%rax,4), %ebx     # 目标配对数之和
    xorl    %r14d, %r14d            # i
    xorl    %r15d, %r15d            # 总乘积

.Ldp_pair:
    movl    %r13d, %eax
    decl    %eax
    subl    %r14d, %eax             # j = n - 1 - i
    cmpl    %eax, %r14d
    jge     .Ldp_ok
    movslq  (%r12,%r14,4), %rcx
    movslq  (%r12,%rax,4), %rdx
    movl    %ecx, %esi
    addl    %edx, %esi
    cmpl    %ebx, %esi
    jne     .Ldp_bad
    imulq   %rdx, %rcx
    addq    %rcx, %r15
    incl    %r14d
    jmp     .Ldp_pair

.Ldp_ok:
    movq    %r15, %rax
    jmp     .Ldp_out
.Ldp_bad:
    movq    $-1, %rax
.Ldp_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   dividePlayers, .-dividePlayers

# 自底向上归并排序
# 输入：rdi = 数组, rsi = 临时数组, edx = 长度
# 输出：rax = 指向有序数组
.Ldsort:
    pushq   %rbx
    pushq   %rbp
    movq    %rdi, %r8
    movq    %rsi, %r9
    movl    %edx, %r10d
    movl    $1, %r11d
.Lds_outer:
    cmpl    %r10d, %r11d
    jge     .Lds_finish
    xorl    %edx, %edx
.Lds_run:
    cmpl    %r10d, %edx
    jge     .Lds_pass
    leal    (%rdx,%r11), %ebx
    cmpl    %r10d, %ebx
    jle     .Lds_mid
    movl    %r10d, %ebx
.Lds_mid:
    leal    (%rdx,%r11,2), %ebp
    cmpl    %r10d, %ebp
    jle     .Lds_end
    movl    %r10d, %ebp
.Lds_end:
    movl    %edx, %esi
    movl    %ebx, %edi
.Lds_merge:
    cmpl    %ebx, %esi
    jge     .Lds_right
    cmpl    %ebp, %edi
    jge     .Lds_left
    movl    (%r8,%rsi,4), %eax
    movl    (%r8,%rdi,4), %ecx
    cmpl    %ecx, %eax
    jg      .Lds_take_r
    movl    %eax, (%r9,%rdx,4)
    incl    %esi
    incl    %edx
    jmp     .Lds_merge
.Lds_take_r:
    movl    %ecx, (%r9,%rdx,4)
    incl    %edi
    incl    %edx
    jmp     .Lds_merge
.Lds_left:
    cmpl    %ebx, %esi
    jge     .Lds_run_end
    movl    (%r8,%rsi,4), %eax
    movl    %eax, (%r9,%rdx,4)
    incl    %esi
    incl    %edx
    jmp     .Lds_left
.Lds_right:
    cmpl    %ebp, %edi
    jge     .Lds_run_end
    movl    (%r8,%rdi,4), %eax
    movl    %eax, (%r9,%rdx,4)
    incl    %edi
    incl    %edx
    jmp     .Lds_right
.Lds_run_end:
    movl    %ebp, %edx
    jmp     .Lds_run
.Lds_pass:
    movq    %r8, %rax
    movq    %r9, %r8
    movq    %rax, %r9
    addl    %r11d, %r11d
    jmp     .Lds_outer
.Lds_finish:
    movq    %r8, %rax
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
dp_scratch:
    .zero   400020

    .section .note.GNU-stack,"",@progbits