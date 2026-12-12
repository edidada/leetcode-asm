# LeetCode 17. Letter Combinations of a Phone Number
# char **letterCombinations(char *digits, int *returnSize)
#
# 回溯：第 depth 位取 digits[depth] 对应的字母表，走到 n 位就 malloc 出字符串。
#
# System V AMD64 ABI: rdi = digits, rsi = returnSize

    .section .rodata
.Llc_map:
    .byte 97,98,99,0, 100,101,102,0, 103,104,105,0, 106,107,108,0
    .byte 109,110,111,0, 112,113,114,115, 116,117,118,0, 119,120,121,122
.Llc_len:
    .byte 3,3,3,3,3,4,3,4

    .bss
    .align 8
.Llc_digits:
    .zero 8
.Llc_n:
    .zero 4
.Llc_cnt:
    .zero 4
.Llc_path:
    .zero 16
.Llc_out:
    .zero 4096

    .text
# lc_rec(edi = depth)
.Llc_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movl    %edi, %r12d             # depth
    cmpl    .Llc_n(%rip), %r12d
    jne     .Llr_recurse

    movl    %r12d, %edi
    incl    %edi
    call    malloc@PLT
    movq    %rax, %rsi
    leaq    .Llc_path(%rip), %rbx
    xorl    %ecx, %ecx
.Llr_cp:
    cmpl    %r12d, %ecx
    jge     .Llr_cp_done
    movzbl  (%rbx,%rcx), %edx
    movb    %dl, (%rsi,%rcx)
    incl    %ecx
    jmp     .Llr_cp
.Llr_cp_done:
    movb    $0, (%rsi,%rcx)
    leaq    .Llc_out(%rip), %rdx
    movl    .Llc_cnt(%rip), %ecx
    movq    %rsi, (%rdx,%rcx,8)
    incl    %ecx
    movl    %ecx, .Llc_cnt(%rip)
    jmp     .Llr_done

.Llr_recurse:
    movq    .Llc_digits(%rip), %rax
    movslq  %r12d, %rcx
    movzbl  (%rax,%rcx), %ebx
    subl    $50, %ebx               # '0' -> 0..7
    leaq    .Llc_len(%rip), %rdx
    movzbl  (%rdx,%rbx), %r13d
    xorl    %r14d, %r14d            # j
.Llr_j:
    cmpl    %r13d, %r14d
    jge     .Llr_done
    movl    %ebx, %eax
    shll    $2, %eax
    addl    %r14d, %eax
    movslq  %eax, %rax
    leaq    .Llc_map(%rip), %rdx
    movzbl  (%rdx,%rax), %edx
    leaq    .Llc_path(%rip), %rax
    movslq  %r12d, %rcx
    movb    %dl, (%rax,%rcx)
    movl    %r12d, %edi
    incl    %edi
    call    .Llc_rec
    incl    %r14d
    jmp     .Llr_j

.Llr_done:
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl letterCombinations
    .type letterCombinations, @function
letterCombinations:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp

    movq    %rsi, %r12              # returnSize
    movq    %rdi, .Llc_digits(%rip)
    movl    $0, .Llc_cnt(%rip)

    movq    %rdi, %rbx
    xorl    %ecx, %ecx
.Llen:
    cmpb    $0, (%rbx,%rcx)
    je      .Llen_done
    incl    %ecx
    jmp     .Llen
.Llen_done:
    movl    %ecx, .Llc_n(%rip)

    testl   %ecx, %ecx
    jz      .Lempty
    xorl    %edi, %edi
    call    .Llc_rec
.Lempty:
    movl    .Llc_cnt(%rip), %eax
    movl    %eax, (%r12)
    leaq    .Llc_out(%rip), %rax

    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size letterCombinations, .-letterCombinations

    .section .note.GNU-stack,"",@progbits


