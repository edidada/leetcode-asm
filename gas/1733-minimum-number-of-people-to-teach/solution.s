# LeetCode 1733. Minimum Number of People to Teach
# int minimumTeachings(int n, int **languages, int languagesSize,
#                      int *languagesColSize, int **friendships,
#                      int friendshipsSize, int *friendshipsColSize)
# 找出所有无法交流的人，然后尝试教他们每一种语言，取需要教的人数最小值。
# 每个人的语言集合用 8 个 64 位字表示（n <= 500）。
#
# System V AMD64 ABI:
#   rdi = n, rsi = languages, rdx = languagesSize, rcx = languagesColSize,
#   r8 = friendships, r9 = friendshipsSize, 8(%rsp) = friendshipsColSize

    .text
    .globl  minimumTeachings
    .type   minimumTeachings, @function
minimumTeachings:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r10d             # n（语言数量）
    movq    %rsi, %r11              # languages
    movq    %rcx, %rbp              # languagesColSize
    movl    %edx, %r14d             # languagesSize（人数）
    movq    %r8, %r12               # friendships
    movl    %r9d, %r13d             # friendshipsSize
    leaq    mt_bits(%rip), %r15
    leaq    mt_need(%rip), %rbx

    # 清零语言位集与 need 数组
    movq    %r15, %rdi
    xorl    %eax, %eax
    movl    $4000, %ecx
    cld
    rep stosq
    movq    %rbx, %rdi
    movl    $512, %ecx
    rep stosb

    # 标记每个人会说的语言
    xorl    %ecx, %ecx
.Lmt_person:
    cmpl    %r14d, %ecx
    jge     .Lmt_friends
    movq    (%r11,%rcx,8), %rdi
    movl    (%rbp,%rcx,4), %edx
    xorl    %esi, %esi
    movq    %rcx, %r8
    shlq    $6, %r8
    addq    %r15, %r8
.Lmt_lang:
    cmpl    %edx, %esi
    jge     .Lmt_next_person
    movl    (%rdi,%rsi,4), %eax
    movl    %eax, %r9d
    shrl    $6, %r9d
    andl    $63, %eax
    btsq    %rax, (%r8,%r9,8)
    incl    %esi
    jmp     .Lmt_lang
.Lmt_next_person:
    incl    %ecx
    jmp     .Lmt_person

    # 找出无法交流的人（friendships 中的下标从 1 开始）
.Lmt_friends:
    xorl    %ecx, %ecx
.Lmt_f_loop:
    cmpl    %r13d, %ecx
    jge     .Lmt_try_lang
    movq    (%r12,%rcx,8), %rdx
    movl    (%rdx), %eax
    movl    4(%rdx), %edx
    decl    %eax
    decl    %edx

    movq    %rax, %r8
    shlq    $6, %r8
    addq    %r15, %r8
    movq    %rdx, %r9
    shlq    $6, %r9
    addq    %r15, %r9

    xorl    %esi, %esi
.Lmt_common:
    cmpl    $8, %esi
    jge     .Lmt_no_common
    movq    (%r8,%rsi,8), %rdi
    andq    (%r9,%rsi,8), %rdi
    jnz     .Lmt_has_common
    incl    %esi
    jmp     .Lmt_common

.Lmt_no_common:
    movb    $1, (%rbx,%rax)
    movb    $1, (%rbx,%rdx)
.Lmt_has_common:
    incl    %ecx
    jmp     .Lmt_f_loop

.Lmt_try_lang:
    movl    $0x7fffffff, %r11d      # best
    movl    $1, %ecx                # 语言
.Lmt_lang_loop:
    cmpl    %r10d, %ecx
    jg      .Lmt_done
    xorl    %esi, %esi              # 需要教的人数
    xorl    %edx, %edx              # 人
.Lmt_person_loop:
    cmpl    %r14d, %edx
    jge     .Lmt_lang_end
    cmpb    $0, (%rbx,%rdx)
    je      .Lmt_p_next
    movq    %rdx, %rax
    shlq    $6, %rax
    addq    %r15, %rax
    movl    %ecx, %edi
    shrl    $6, %edi
    movl    %ecx, %r9d
    andl    $63, %r9d
    btq     %r9, (%rax,%rdi,8)
    jc      .Lmt_p_next
    incl    %esi
.Lmt_p_next:
    incl    %edx
    jmp     .Lmt_person_loop
.Lmt_lang_end:
    cmpl    %r11d, %esi
    jge     .Lmt_l_next
    movl    %esi, %r11d
.Lmt_l_next:
    incl    %ecx
    jmp     .Lmt_lang_loop

.Lmt_done:
    movl    %r11d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumTeachings, .-minimumTeachings

    .bss
    .align  8
mt_bits:
    .zero   32000
mt_need:
    .zero   512

    .section .note.GNU-stack,"",@progbits