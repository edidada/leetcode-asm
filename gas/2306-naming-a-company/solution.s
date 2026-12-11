# LeetCode 2306. Naming a Company
# long long distinctNames(char **ideas, int ideasSize)
# 按首字母分组，并对每组内的后缀排序去重。交换两个不同首字母时，合法方案数为
#   (uniq[a] - common) * (uniq[b] - common)，两个方向各算一次。
#
# System V AMD64 ABI: rdi = ideas, esi = ideasSize, 返回值 rax

    .text
# 比较两个完整字符串，返回 -1/0/1
.Lcmp_full:
    movq    %rdi, %r8
    movq    %rsi, %r9
.Lcf_loop:
    movzbl  (%r8), %eax
    movzbl  (%r9), %edx
    cmpl    %edx, %eax
    jl      .Lcf_less
    jg      .Lcf_greater
    testl   %eax, %eax
    jz      .Lcf_equal
    incq    %r8
    incq    %r9
    jmp     .Lcf_loop
.Lcf_less:
    movl    $-1, %eax
    ret
.Lcf_greater:
    movl    $1, %eax
    ret
.Lcf_equal:
    xorl    %eax, %eax
    ret

# 比较两个字符串去掉首字母后的后缀，返回 -1/0/1
.Lcmp_suffix:
    leaq    1(%rdi), %r8
    leaq    1(%rsi), %r9
.Lcsuf_loop:
    movzbl  (%r8), %eax
    movzbl  (%r9), %edx
    cmpl    %edx, %eax
    jl      .Lcsuf_less
    jg      .Lcsuf_greater
    testl   %eax, %eax
    jz      .Lcsuf_equal
    incq    %r8
    incq    %r9
    jmp     .Lcsuf_loop
.Lcsuf_less:
    movl    $-1, %eax
    ret
.Lcsuf_greater:
    movl    $1, %eax
    ret
.Lcsuf_equal:
    xorl    %eax, %eax
    ret

# 快速排序指针数组：rdi = 数组, esi = lo, edx = hi
.Lsort_ideas:
    cmpl    %edx, %esi
    jge     .Lsi_ret
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d

    movl    %r13d, %eax
    addl    %r14d, %eax
    shrl    $1, %eax
    movq    (%r12,%rax,8), %rcx
    movq    (%r12,%r14,8), %rdx
    movq    %rdx, (%r12,%rax,8)
    movq    %rcx, (%r12,%r14,8)
    movq    (%r12,%r14,8), %r15     # pivot

    leal    -1(%r13), %ebx
    movl    %r13d, %ebp
.Lsi_part:
    cmpl    %r14d, %ebp
    jge     .Lsi_part_done
    movq    (%r12,%rbp,8), %rdi
    movq    %r15, %rsi
    call    .Lcmp_full
    testl   %eax, %eax
    jge     .Lsi_part_next
    incl    %ebx
    movq    (%r12,%rbx,8), %rcx
    movq    (%r12,%rbp,8), %rdx
    movq    %rdx, (%r12,%rbx,8)
    movq    %rcx, (%r12,%rbp,8)
.Lsi_part_next:
    incl    %ebp
    jmp     .Lsi_part
.Lsi_part_done:
    incl    %ebx
    movq    (%r12,%rbx,8), %rcx
    movq    (%r12,%r14,8), %rdx
    movq    %rdx, (%r12,%rbx,8)
    movq    %rcx, (%r12,%r14,8)

    movq    %r12, %rdi
    movl    %r13d, %esi
    leal    -1(%rbx), %edx
    call    .Lsort_ideas
    movq    %r12, %rdi
    leal    1(%rbx), %esi
    movl    %r14d, %edx
    call    .Lsort_ideas

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
.Lsi_ret:
    ret

# 统计两个已排序组中相同后缀的个数，重复后缀只算一次
# rdi = 数组, esi = aStart, edx = aEnd, ecx = bStart, r8d = bEnd
.Lcount_common:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d
    movl    %ecx, %r15d
    movl    %r8d, %ebp
    xorl    %ebx, %ebx

.Lcc_loop:
    cmpl    %r14d, %r13d
    jge     .Lcc_done
    cmpl    %ebp, %r15d
    jge     .Lcc_done
    movq    (%r12,%r13,8), %rdi
    movq    (%r12,%r15,8), %rsi
    call    .Lcmp_suffix
    testl   %eax, %eax
    jl      .Lcc_adv_a
    jg      .Lcc_adv_b

    incl    %ebx                    # 相同后缀
.Lcc_skip_a:
    incl    %r13d
    cmpl    %r14d, %r13d
    jge     .Lcc_skip_b_start
    movq    (%r12,%r13,8), %rdi
    movq    (%r12,%r15,8), %rsi
    call    .Lcmp_suffix
    testl   %eax, %eax
    jz      .Lcc_skip_a
.Lcc_skip_b_start:
.Lcc_skip_b:
    incl    %r15d
    cmpl    %ebp, %r15d
    jge     .Lcc_loop
    movq    (%r12,%r13,8), %rdi
    movq    (%r12,%r15,8), %rsi
    call    .Lcmp_suffix
    testl   %eax, %eax
    jz      .Lcc_skip_b
    jmp     .Lcc_loop

.Lcc_adv_a:
    incl    %r13d
    jmp     .Lcc_loop
.Lcc_adv_b:
    incl    %r15d
    jmp     .Lcc_loop
.Lcc_done:
    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .globl  distinctNames
    .type   distinctNames, @function
distinctNames:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d

    leaq    dn_arr(%rip), %rdi
    xorl    %ecx, %ecx
.Ldn_copy:
    cmpl    %r13d, %ecx
    jge     .Ldn_sorted
    movq    (%r12,%rcx,8), %rax
    movq    %rax, (%rdi,%rcx,8)
    incl    %ecx
    jmp     .Ldn_copy
.Ldn_sorted:
    leaq    dn_arr(%rip), %rdi
    xorl    %esi, %esi
    leal    -1(%r13), %edx
    call    .Lsort_ideas

    leaq    dn_arr(%rip), %r12
    xorl    %r14d, %r14d            # idx
    xorl    %r15d, %r15d            # letter
.Ldn_letter_loop:
    cmpl    $26, %r15d
    jge     .Ldn_letters_done
    leaq    dn_start(%rip), %rax
    movl    %r14d, (%rax,%r15,4)
.Ldn_advance:
    cmpl    %r13d, %r14d
    jge     .Ldn_end_group
    movq    (%r12,%r14,8), %rax
    movzbl  (%rax), %ecx
    leal    97(%r15), %edx          # 'a' + letter
    cmpl    %edx, %ecx
    jne     .Ldn_end_group
    incl    %r14d
    jmp     .Ldn_advance
.Ldn_end_group:
    leaq    dn_end(%rip), %rax
    movl    %r14d, (%rax,%r15,4)

    # 统计该组内不同后缀数量
    leaq    dn_start(%rip), %rax
    movl    (%rax,%r15,4), %ebp
    xorl    %ebx, %ebx
    xorl    %r11d, %r11d
.Ldn_uniq_loop:
    cmpl    %r14d, %ebp
    jge     .Ldn_uniq_done
    testl   %ebx, %ebx
    jz      .Ldn_new_unique
    movq    (%r12,%rbp,8), %rdi
    movq    %r11, %rsi
    call    .Lcmp_suffix
    testl   %eax, %eax
    jz      .Ldn_uniq_next
.Ldn_new_unique:
    incl    %ebx
    movq    (%r12,%rbp,8), %r11
.Ldn_uniq_next:
    incl    %ebp
    jmp     .Ldn_uniq_loop
.Ldn_uniq_done:
    leaq    dn_uniq(%rip), %rax
    movl    %ebx, (%rax,%r15,4)
    incl    %r15d
    jmp     .Ldn_letter_loop

.Ldn_letters_done:
    xorl    %r14d, %r14d            # i
    xorl    %ebx, %ebx              # answer
.Ldn_outer:
    cmpl    $26, %r14d
    jge     .Ldn_done
    leal    1(%r14), %r15d
.Ldn_inner:
    cmpl    $26, %r15d
    jge     .Ldn_next_i
    leaq    dn_uniq(%rip), %rax
    movl    (%rax,%r14,4), %ecx
    testl   %ecx, %ecx
    jz      .Ldn_next_j
    movl    (%rax,%r15,4), %edx
    testl   %edx, %edx
    jz      .Ldn_next_j

    leaq    dn_arr(%rip), %rdi
    leaq    dn_start(%rip), %rax
    movl    (%rax,%r14,4), %esi
    leaq    dn_end(%rip), %rax
    movl    (%rax,%r14,4), %edx
    leaq    dn_start(%rip), %rax
    movl    (%rax,%r15,4), %ecx
    leaq    dn_end(%rip), %rax
    movl    (%rax,%r15,4), %r8d
    call    .Lcount_common

    leaq    dn_uniq(%rip), %r10
    movl    (%r10,%r14,4), %ecx
    subl    %eax, %ecx
    movl    (%r10,%r15,4), %edx
    subl    %eax, %edx
    movslq  %ecx, %rcx
    movslq  %edx, %rdx
    imulq   %rdx, %rcx
    addq    %rcx, %rcx              # 两个方向的公司名都算不同
    addq    %rcx, %rbx

.Ldn_next_j:
    incl    %r15d
    jmp     .Ldn_inner
.Ldn_next_i:
    incl    %r14d
    jmp     .Ldn_outer

.Ldn_done:
    movq    %rbx, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   distinctNames, .-distinctNames

    .bss
    .align  8
dn_arr:
    .zero   400040
    .align  4
dn_start:
    .zero   104
dn_end:
    .zero   104
dn_uniq:
    .zero   104

    .section .note.GNU-stack,"",@progbits