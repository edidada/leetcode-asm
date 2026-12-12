# LeetCode 47. Permutations II
# int **permuteUnique(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)

    .bss
    .align 8
.Lpu_a:
    .zero 32
.Lpu_used:
    .zero 8
.Lpu_path:
    .zero 32
.Lpu_n:
    .zero 4
.Lpu_cnt:
    .zero 4
.Lpu_buf:
    .zero 1290240
.Lpu_out:
    .zero 322560
.Lpu_cols:
    .zero 161280

    .text
# pu_rec(edi = depth)
.Lpu_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    cmpl    .Lpu_n(%rip), %r12d
    jne     .Lpr_rec

    movl    .Lpu_cnt(%rip), %eax
    imull   $8, %eax, %edx
    leaq    .Lpu_buf(%rip), %rbx
    movslq  %edx, %rdx
    leaq    (%rbx,%rdx,4), %rbx
    leaq    .Lpu_path(%rip), %rsi
    xorl    %ecx, %ecx
.Lpr_cp:
    cmpl    %r12d, %ecx
    jge     .Lpr_cp_done
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lpr_cp
.Lpr_cp_done:
    movl    .Lpu_cnt(%rip), %eax
    leaq    .Lpu_out(%rip), %rdx
    movslq  %eax, %rcx
    movq    %rbx, (%rdx,%rcx,8)
    leaq    .Lpu_cols(%rip), %rdx
    movl    %r12d, (%rdx,%rcx,4)
    incl    %eax
    movl    %eax, .Lpu_cnt(%rip)
    jmp     .Lpr_done

.Lpr_rec:
    xorl    %r14d, %r14d
.Lpr_iloop:
    cmpl    .Lpu_n(%rip), %r14d
    jge     .Lpr_done
    leaq    .Lpu_used(%rip), %rax
    movslq  %r14d, %rcx
    cmpb    $0, (%rax,%rcx)
    jne     .Lpr_next
    testl   %r14d, %r14d
    jz      .Lpr_ok
    leaq    .Lpu_a(%rip), %rax
    movslq  %r14d, %rcx
    movl    (%rax,%rcx,4), %edx
    cmpl    -4(%rax,%rcx,4), %edx
    jne     .Lpr_ok
    leaq    .Lpu_used(%rip), %rbx
    cmpb    $0, -1(%rbx,%rcx)
    je      .Lpr_next
.Lpr_ok:
    leaq    .Lpu_a(%rip), %rax
    movslq  %r14d, %rcx
    movl    (%rax,%rcx,4), %edx
    leaq    .Lpu_path(%rip), %rbx
    movslq  %r12d, %rax
    movl    %edx, (%rbx,%rax,4)
    leaq    .Lpu_used(%rip), %rbx
    movb    $1, (%rbx,%rcx)
    movl    %r12d, %edi
    incl    %edi
    call    .Lpu_rec
    leaq    .Lpu_used(%rip), %rbx
    movslq  %r14d, %rcx
    movb    $0, (%rbx,%rcx)
.Lpr_next:
    incl    %r14d
    jmp     .Lpr_iloop

.Lpr_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl permuteUnique
    .type permuteUnique, @function
permuteUnique:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movl    %esi, %r12d
    movq    %rdx, %r13
    movq    %rcx, %r14
    movl    %r12d, .Lpu_n(%rip)
    movl    $0, .Lpu_cnt(%rip)

    leaq    .Lpu_a(%rip), %rbx
    xorl    %ecx, %ecx
.Lpm_cp:
    cmpl    %r12d, %ecx
    jge     .Lpm_cp_done
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lpm_cp
.Lpm_cp_done:
    leaq    .Lpu_used(%rip), %rdi
    xorl    %eax, %eax
    movl    $8, %ecx
    rep stosb

    movl    $1, %ecx
.Lpm_isi:
    cmpl    %r12d, %ecx
    jge     .Lpm_sorted
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %ecx, %r10d
    decl    %r10d
.Lpm_isj:
    testl   %r10d, %r10d
    js      .Lpm_isput
    movslq  %r10d, %rax
    movl    (%rbx,%rax,4), %r11d
    cmpl    %edx, %r11d
    jle     .Lpm_isput
    movl    %r11d, 4(%rbx,%rax,4)
    decl    %r10d
    jmp     .Lpm_isj
.Lpm_isput:
    movslq  %r10d, %rax
    movl    %edx, 4(%rbx,%rax,4)
    incl    %ecx
    jmp     .Lpm_isi
.Lpm_sorted:
    xorl    %edi, %edi
    call    .Lpu_rec

    movl    .Lpu_cnt(%rip), %eax
    movl    %eax, (%r13)
    leaq    .Lpu_cols(%rip), %rax
    movq    %rax, (%r14)
    leaq    .Lpu_out(%rip), %rax

    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size permuteUnique, .-permuteUnique

    .section .note.GNU-stack,"",@progbits
