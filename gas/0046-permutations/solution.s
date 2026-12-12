# LeetCode 46. Permutations
# int **permute(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)
#
# 交换法回溯：把 nums 拷到 .bss 工作数组（不改调用方），permute(k) 里把
# work[k] 与 work[i] (i >= k) 依次交换、递归、再换回来；k == n 时
# malloc(n*4) 拷出一份结果。指针数组与列宽数组都在 .bss 静态区。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize,
#                    rcx = returnColumnSizes

    .bss
    .align 8
.Lpm_n:
    .zero 4
.Lpm_cnt:
    .zero 4
.Lpm_work:
    .zero 256
.Lpm_cols:
    .zero 4096
    .align 8
.Lpm_out:
    .zero 8192

    .text
# ---------------------------------------------------------------------------
# pm_rec(edi = k)
# ---------------------------------------------------------------------------
.Lpm_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movl    %edi, %r12d             # k
    movl    .Lpm_n(%rip), %eax
    cmpl    %eax, %r12d
    jne     .Lpr_recurse

    movl    %eax, %edi              # malloc(n * 4)
    shll    $2, %edi
    call    malloc@PLT
    movq    %rax, %rsi
    leaq    .Lpm_work(%rip), %rbx
    xorl    %ecx, %ecx
.Lpr_cp:
    cmpl    %r12d, %ecx
    jge     .Lpr_cp_done
    movl    (%rbx,%rcx,4), %edx
    movl    %edx, (%rsi,%rcx,4)
    incl    %ecx
    jmp     .Lpr_cp
.Lpr_cp_done:
    leaq    .Lpm_out(%rip), %rdx
    movl    .Lpm_cnt(%rip), %ecx
    movq    %rsi, (%rdx,%rcx,8)
    incl    %ecx
    movl    %ecx, .Lpm_cnt(%rip)
    jmp     .Lpr_done

.Lpr_recurse:
    movl    %r12d, %r13d            # i = k
.Lpr_iloop:
    movl    .Lpm_n(%rip), %eax
    cmpl    %eax, %r13d
    jge     .Lpr_done
    leaq    .Lpm_work(%rip), %rbx
    movl    %r12d, %eax
    movl    %r13d, %ecx
    movl    (%rbx,%rax,4), %edx
    movl    (%rbx,%rcx,4), %esi
    movl    %esi, (%rbx,%rax,4)
    movl    %edx, (%rbx,%rcx,4)

    movl    %r12d, %edi
    incl    %edi
    call    .Lpm_rec

    leaq    .Lpm_work(%rip), %rbx
    movl    %r12d, %eax
    movl    %r13d, %ecx
    movl    (%rbx,%rax,4), %edx
    movl    (%rbx,%rcx,4), %esi
    movl    %esi, (%rbx,%rax,4)
    movl    %edx, (%rbx,%rcx,4)

    incl    %r13d
    jmp     .Lpr_iloop

.Lpr_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

# ---------------------------------------------------------------------------
# permute
# ---------------------------------------------------------------------------
    .globl permute
    .type permute, @function
permute:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # n
    movq    %rdx, %r14              # returnSize
    movq    %rcx, %r15              # &returnColumnSizes

    movl    %esi, .Lpm_n(%rip)
    movl    $0, .Lpm_cnt(%rip)

    leaq    .Lpm_work(%rip), %rbx
    xorl    %ecx, %ecx
.Lpm_cp:
    cmpl    %r13d, %ecx
    jge     .Lpm_cp_done
    movslq  %ecx, %rax
    movl    (%r12,%rax,4), %edx
    movl    %edx, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lpm_cp
.Lpm_cp_done:
    leaq    .Lpm_cols(%rip), %rax
    movq    %rax, (%r15)

    xorl    %edi, %edi
    call    .Lpm_rec

    movl    .Lpm_cnt(%rip), %eax
    movl    %eax, (%r14)

    leaq    .Lpm_cols(%rip), %rdx
    xorl    %ecx, %ecx
.Lpm_fill:
    cmpl    %eax, %ecx
    jge     .Lpm_fill_done
    movl    %r13d, (%rdx,%rcx,4)
    incl    %ecx
    jmp     .Lpm_fill
.Lpm_fill_done:
    leaq    .Lpm_out(%rip), %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size permute, .-permute

    .section .note.GNU-stack,"",@progbits
