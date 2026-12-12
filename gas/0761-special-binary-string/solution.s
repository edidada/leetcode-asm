# LeetCode 761. Special Binary String
# char *makeLargestSpecial(char *s)
#
# 递归：把 s 拆成若干个连续的「特殊子串」（1 的个数不少于 0 的个数，且最终平衡）。
# 每个子串内部递归求解，外层包成 "1" + inner + "0"，再把所有块按字典序降序拼接。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  makeLargestSpecial
    .type   makeLargestSpecial, @function
makeLargestSpecial:
    pushq   %rbx
    pushq   %r12
    movq    %rdi, %r12
    movq    $0, g_ap(%rip)
    xorl    %ecx, %ecx
.Lmk_len:
    cmpb    $0, (%r12,%rcx)
    je      .Lmk_got
    incl    %ecx
    jmp     .Lmk_len
.Lmk_got:
    movslq  %ecx, %rsi
    movq    %r12, %rdi
    call    .Lmk_build
    popq    %r12
    popq    %rbx
    ret
    .size   makeLargestSpecial, .-makeLargestSpecial

# alloc(edi = bytes) -> rax
.Lmk_alloc:
    movl    %edi, %ecx
    addl    $8, %ecx
    leaq    g_arena(%rip), %rdx
    movq    g_ap(%rip), %rax
    addq    %rax, %rdx
    movslq  %ecx, %rcx
    addq    %rcx, %rax
    movq    %rax, g_ap(%rip)
    movq    %rdx, %rax
    ret

# scmp(rdi=a, rsi=b) -> eax = 1/0/-1
.Lmk_scmp:
.Lmk_scmp_loop:
    movb    (%rdi), %al
    movb    (%rsi), %dl
    cmpb    %dl, %al
    ja      .Lmk_gt
    jb      .Lmk_lt
    testb   %al, %al
    jz      .Lmk_eq
    incq    %rdi
    incq    %rsi
    jmp     .Lmk_scmp_loop
.Lmk_gt:
    movl    $1, %eax
    ret
.Lmk_lt:
    movl    $-1, %eax
    ret
.Lmk_eq:
    xorl    %eax, %eax
    ret

# build(rdi = s, esi = len) -> rax = 新串
.Lmk_build:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $280, %rsp

    movq    %rdi, %r12
    movl    %esi, %r13d
    leal    1(%r13), %edi
    call    .Lmk_alloc
    movq    %rax, %r14              # 输出缓冲
    xorl    %r15d, %r15d            # 块数
    xorl    %ebx, %ebx              # 当前块起点
    xorl    %ebp, %ebp              # 括号平衡
    movl    $0, 256(%rsp)           # i

.Lmk_scan:
    movl    256(%rsp), %ecx
    cmpl    %r13d, %ecx
    jge     .Lmk_parts_done
    movslq  %ecx, %rax
    cmpb    $49, (%r12,%rax)        # '1'
    jne     .Lmk_z
    incl    %ebp
    jmp     .Lmk_chk
.Lmk_z:
    decl    %ebp
.Lmk_chk:
    testl   %ebp, %ebp
    jnz     .Lmk_scan_next
    movl    %ecx, %esi
    subl    %ebx, %esi
    incl    %esi                    # 块长度
    movslq  %ebx, %rdi
    addq    %r12, %rdi
    call    .Lmk_part
    movslq  %r15d, %rcx
    movq    %rax, (%rsp,%rcx,8)
    incl    %r15d
    movl    256(%rsp), %ebx
    incl    %ebx
.Lmk_scan_next:
    incl    256(%rsp)
    jmp     .Lmk_scan

.Lmk_parts_done:
    # 块按字典序降序做插入排序
    movl    $1, %ecx
.Lmk_si:
    cmpl    %r15d, %ecx
    jge     .Lmk_sd
    movslq  %ecx, %rax
    movq    (%rsp,%rax,8), %rdx     # key
    movl    %ecx, %edi
.Lmk_sj:
    testl   %edi, %edi
    jle     .Lmk_place
    movslq  %edi, %rax
    movq    -8(%rsp,%rax,8), %rbp   # prev
    pushq   %rcx
    pushq   %rdx
    pushq   %rdi
    subq    $8, %rsp
    movq    %rbp, %rdi
    movq    %rdx, %rsi
    call    .Lmk_scmp
    addq    $8, %rsp
    popq    %rdi
    popq    %rdx
    popq    %rcx
    testl   %eax, %eax
    jge     .Lmk_place
    movslq  %edi, %rax
    movq    %rbp, (%rsp,%rax,8)
    decl    %edi
    jmp     .Lmk_sj
.Lmk_place:
    movslq  %edi, %rax
    movq    %rdx, (%rsp,%rax,8)
    incl    %ecx
    jmp     .Lmk_si

.Lmk_sd:
    movq    %r14, %rdi
    xorl    %ecx, %ecx
.Lmk_cat:
    cmpl    %r15d, %ecx
    jge     .Lmk_cat_done
    movslq  %ecx, %rax
    movq    (%rsp,%rax,8), %rsi
.Lmk_cpy:
    movb    (%rsi), %al
    testb   %al, %al
    jz      .Lmk_cat_next
    movb    %al, (%rdi)
    incq    %rdi
    incq    %rsi
    jmp     .Lmk_cpy
.Lmk_cat_next:
    incl    %ecx
    jmp     .Lmk_cat
.Lmk_cat_done:
    movb    $0, (%rdi)
    movq    %r14, %rax

    addq    $280, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

# part(rdi = 起点, esi = 总长) -> rax = "1" + build(内部) + "0"
.Lmk_part:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %r12
    movl    %esi, %r13d
    leal    1(%r13), %edi
    call    .Lmk_alloc
    movq    %rax, %r14
    movb    $49, (%r14)             # '1'

    leaq    1(%r12), %rdi
    leal    -2(%r13), %esi
    call    .Lmk_build

    movq    %rax, %rsi
    leaq    1(%r14), %rdi
    movl    %r13d, %ecx
    subl    $2, %ecx
.Lmk_pcpy:
    testl   %ecx, %ecx
    jle     .Lmk_pcpy_done
    movb    (%rsi), %al
    movb    %al, (%rdi)
    incq    %rsi
    incq    %rdi
    decl    %ecx
    jmp     .Lmk_pcpy
.Lmk_pcpy_done:
    movb    $48, (%rdi)             # '0'
    movb    $0, 1(%rdi)
    movq    %r14, %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
g_ap:
    .zero   8
g_arena:
    .zero   65536

    .section .note.GNU-stack,"",@progbits
