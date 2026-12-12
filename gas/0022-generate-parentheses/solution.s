# LeetCode 22. Generate Parentheses
# char **generateParenthesis(int n, int *returnSize)
#
# 回溯：先放 '(' 再放 ')'，深度到 2n 就把路径拷成 malloc 出来的字符串。
# 结果指针数组与路径缓冲都用 .bss 静态区（n <= 8 时最多 1430 个结果），
# 只有字符串本身是 malloc 的。
#
# System V AMD64 ABI: edi = n, rsi = returnSize

    .bss
    .align 8
.Lgen_n:
    .zero 4
.Lgen_cnt:
    .zero 4
.Lgen_path:
    .zero 32
    .align 8
.Lgen_out:
    .zero 32768

    .text
# ---------------------------------------------------------------------------
# gen_rec(edi = open, esi = close, edx = depth)
# ---------------------------------------------------------------------------
.Lgen_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movl    %edi, %ebx              # open
    movl    %esi, %r12d             # close
    movl    %edx, %r13d             # depth

    movl    .Lgen_n(%rip), %eax
    addl    %eax, %eax
    cmpl    %eax, %r13d
    jl      .Lgr_open               # 还没到 2n

    movl    %r13d, %edi             # malloc(depth + 1)
    incl    %edi
    call    malloc@PLT
    movq    %rax, %rsi
    leaq    .Lgen_path(%rip), %rbx
    xorl    %ecx, %ecx
.Lgr_cp:
    cmpl    %r13d, %ecx
    jge     .Lgr_cp_done
    movzbl  (%rbx,%rcx,1), %edx
    movb    %dl, (%rsi,%rcx,1)
    incl    %ecx
    jmp     .Lgr_cp
.Lgr_cp_done:
    movb    $0, (%rsi,%rcx,1)
    leaq    .Lgen_out(%rip), %rdx
    movl    .Lgen_cnt(%rip), %ecx
    movq    %rsi, (%rdx,%rcx,8)
    incl    %ecx
    movl    %ecx, .Lgen_cnt(%rip)
    jmp     .Lgr_done

.Lgr_open:
    cmpl    .Lgen_n(%rip), %ebx
    jge     .Lgr_close
    leaq    .Lgen_path(%rip), %rdx
    movslq  %r13d, %rax
    movb    $40, (%rdx,%rax,1)      # '('
    movl    %ebx, %edi
    incl    %edi
    movl    %r12d, %esi
    movl    %r13d, %edx
    incl    %edx
    call    .Lgen_rec

.Lgr_close:
    cmpl    %ebx, %r12d
    jge     .Lgr_done
    leaq    .Lgen_path(%rip), %rdx
    movslq  %r13d, %rax
    movb    $41, (%rdx,%rax,1)      # ')'
    movl    %ebx, %edi
    movl    %r12d, %esi
    incl    %esi
    movl    %r13d, %edx
    incl    %edx
    call    .Lgen_rec

.Lgr_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# ---------------------------------------------------------------------------
# generateParenthesis
# ---------------------------------------------------------------------------
    .globl generateParenthesis
    .type generateParenthesis, @function
generateParenthesis:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp

    movq    %rsi, %r12              # returnSize
    movl    %edi, .Lgen_n(%rip)
    movl    $0, .Lgen_cnt(%rip)

    xorl    %edi, %edi
    xorl    %esi, %esi
    xorl    %edx, %edx
    call    .Lgen_rec

    movl    .Lgen_cnt(%rip), %ecx
    movl    %ecx, (%r12)
    leaq    .Lgen_out(%rip), %rax

    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size generateParenthesis, .-generateParenthesis

    .section .note.GNU-stack,"",@progbits
