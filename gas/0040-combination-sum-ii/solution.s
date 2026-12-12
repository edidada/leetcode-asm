# LeetCode 40. Combination Sum II
# int **combinationSum2(int *candidates, int n, int target, int *returnSize, int **returnColumnSizes)

    .bss
    .align 8
.Lc2_a:
    .zero 256
.Lc2_n:
    .zero 4
.Lc2_cnt:
    .zero 4
.Lc2_path:
    .zero 128
.Lc2_buf:
    .zero 131072
.Lc2_out:
    .zero 8192
.Lc2_cols:
    .zero 4096

    .text
# cs2_rec(edi = start, esi = rem, edx = depth)
.Lc2_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    movl    %esi, %r13d
    movl    %edx, %r14d

    testl   %r13d, %r13d
    jnz     .Lc2_rec_go

    movl    .Lc2_cnt(%rip), %eax
    imull   $32, %eax, %edx
    leaq    .Lc2_buf(%rip), %rbx
    movslq  %edx, %rdx
    leaq    (%rbx,%rdx,4), %rbx
    leaq    .Lc2_path(%rip), %r15
    xorl    %ecx, %ecx
.Lc2_cp:
    cmpl    %r14d, %ecx
    jge     .Lc2_cp_done
    movslq  %ecx, %rax
    movl    (%r15,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lc2_cp
.Lc2_cp_done:
    movl    .Lc2_cnt(%rip), %eax
    leaq    .Lc2_out(%rip), %rdx
    movslq  %eax, %rcx
    movq    %rbx, (%rdx,%rcx,8)
    leaq    .Lc2_cols(%rip), %rdx
    movl    %r14d, (%rdx,%rcx,4)
    incl    %eax
    movl    %eax, .Lc2_cnt(%rip)
    jmp     .Lc2_done

.Lc2_rec_go:
    movl    %r12d, %r15d
.Lc2_i:
    cmpl    .Lc2_n(%rip), %r15d
    jge     .Lc2_done
    cmpl    %r12d, %r15d
    je      .Lc2_nodup
    leaq    .Lc2_a(%rip), %rax
    movslq  %r15d, %rcx
    movl    (%rax,%rcx,4), %edx
    cmpl    -4(%rax,%rcx,4), %edx
    je      .Lc2_next
.Lc2_nodup:
    leaq    .Lc2_a(%rip), %rax
    movslq  %r15d, %rcx
    movl    (%rax,%rcx,4), %ebx
    cmpl    %r13d, %ebx
    jg      .Lc2_done
    leaq    .Lc2_path(%rip), %rax
    movslq  %r14d, %rcx
    movl    %ebx, (%rax,%rcx,4)
    movl    %r15d, %edi
    incl    %edi
    movl    %r13d, %esi
    subl    %ebx, %esi
    movl    %r14d, %edx
    incl    %edx
    call    .Lc2_rec
.Lc2_next:
    incl    %r15d
    jmp     .Lc2_i

.Lc2_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl combinationSum2
    .type combinationSum2, @function
combinationSum2:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movl    %esi, %r12d
    movl    %edx, %r13d
    movq    %rcx, %r14
    movq    %r8, (%rsp)
    movl    %r12d, .Lc2_n(%rip)
    movl    $0, .Lc2_cnt(%rip)

    leaq    .Lc2_a(%rip), %rbx
    xorl    %ecx, %ecx
.Lc2_copy:
    cmpl    %r12d, %ecx
    jge     .Lc2_copy_done
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rbx,%rax,4)
    incl    %ecx
    jmp     .Lc2_copy
.Lc2_copy_done:
    movl    $1, %ecx
.Lc2_isi:
    cmpl    %r12d, %ecx
    jge     .Lc2_sorted
    movslq  %ecx, %rax
    movl    (%rbx,%rax,4), %edx
    movl    %ecx, %r10d
    decl    %r10d
.Lc2_isj:
    testl   %r10d, %r10d
    js      .Lc2_isput
    movslq  %r10d, %rax
    movl    (%rbx,%rax,4), %r11d
    cmpl    %edx, %r11d
    jle     .Lc2_isput
    movl    %r11d, 4(%rbx,%rax,4)
    decl    %r10d
    jmp     .Lc2_isj
.Lc2_isput:
    movslq  %r10d, %rax
    movl    %edx, 4(%rbx,%rax,4)
    incl    %ecx
    jmp     .Lc2_isi
.Lc2_sorted:
    xorl    %edi, %edi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lc2_rec

    movl    .Lc2_cnt(%rip), %eax
    movl    %eax, (%r14)
    movq    (%rsp), %rcx
    leaq    .Lc2_cols(%rip), %rax
    movq    %rax, (%rcx)
    leaq    .Lc2_out(%rip), %rax

    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size combinationSum2, .-combinationSum2

    .section .note.GNU-stack,"",@progbits
