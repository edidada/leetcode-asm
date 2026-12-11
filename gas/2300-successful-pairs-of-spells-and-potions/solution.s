# LeetCode 2300. Successful Pairs of Spells and Potions
# int *successfulPairs(int *spells, int spellsSize, int *potions,
#                      int potionsSize, long long success, int *returnSize)
# 把药水排序后，对每个咒语二分查找第一个满足 spell * potion >= success
# 的药水下标 pos，成功配对数就是 potionsSize - pos。乘积用 64 位。
#
# System V AMD64 ABI: rdi = spells, esi = spellsSize, rdx = potions,
#                     ecx = potionsSize, r8 = success, r9 = returnSize

    .text
    .globl  successfulPairs
    .type   successfulPairs, @function
successfulPairs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # spells
    movl    %esi, %r12d             # spellsSize
    movl    %ecx, %r13d             # potionsSize
    movq    %r8, %r14               # success
    movq    %r9, %r15               # returnSize

    leaq    pairs_potions(%rip), %rsi
    xorl    %ecx, %ecx
.Lsp_copy:
    cmpl    %r13d, %ecx
    jge     .Lsp_sort
    movl    (%rdx,%rcx,4), %eax
    movl    %eax, (%rsi,%rcx,4)
    incl    %ecx
    jmp     .Lsp_copy

.Lsp_sort:
    leaq    pairs_potions(%rip), %rdi
    movl    %r13d, %esi
    call    .Lpairs_sort

    movl    %r12d, (%r15)
    leaq    pairs_potions(%rip), %rsi
    leaq    pairs_result(%rip), %rdi
    xorl    %r8d, %r8d              # i = 0

.Lsp_spell_loop:
    cmpl    %r12d, %r8d
    jge     .Lsp_done

    movslq  (%rbx,%r8,4), %r10      # spell
    xorl    %eax, %eax              # lo = 0
    movl    %r13d, %ecx             # hi = potionsSize
.Lsp_bs_loop:
    cmpl    %ecx, %eax
    jge     .Lsp_bs_done
    leal    (%rax,%rcx), %edx
    shrl    $1, %edx                # mid
    movslq  (%rsi,%rdx,4), %r11
    imulq   %r10, %r11
    cmpq    %r14, %r11
    jge     .Lsp_go_left
    leal    1(%rdx), %eax           # lo = mid + 1
    jmp     .Lsp_bs_loop
.Lsp_go_left:
    movl    %edx, %ecx              # hi = mid
    jmp     .Lsp_bs_loop

.Lsp_bs_done:
    movl    %r13d, %edx
    subl    %eax, %edx              # count = m - lo
    movl    %edx, (%rdi,%r8,4)
    incl    %r8d
    jmp     .Lsp_spell_loop

.Lsp_done:
    movq    %rdi, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   successfulPairs, .-successfulPairs

# pairs_sort(int *a, int n) —— 原地堆排序（升序）
.Lpairs_sort:
    cmpl    $2, %esi
    jl      .Lps_ret
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d

    movl    %esi, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lps_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lpairs_sift
    decl    %r13d
    jns     .Lps_build

    movl    %r12d, %r13d
    decl    %r13d
.Lps_extract:
    movl    (%rbx), %eax
    movl    (%rbx,%r13,4), %ecx
    movl    %ecx, (%rbx)
    movl    %eax, (%rbx,%r13,4)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lpairs_sift
    decl    %r13d
    jnz     .Lps_extract

    popq    %r13
    popq    %r12
    popq    %rbx
.Lps_ret:
    ret

# pairs_sift(int *a, int start, int end)，end 为开区间
.Lpairs_sift:
    movl    %esi, %eax
    movl    (%rdi,%rax,4), %r8d
.Lpsi_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lpsi_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lpsi_no_right
    movl    (%rdi,%rcx,4), %r10d
    movl    (%rdi,%r9,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lpsi_no_right
    movl    %r9d, %ecx
.Lpsi_no_right:
    movl    (%rdi,%rcx,4), %r9d
    cmpl    %r9d, %r8d
    jge     .Lpsi_place
    movl    %r9d, (%rdi,%rax,4)
    movl    %ecx, %eax
    jmp     .Lpsi_loop
.Lpsi_place:
    movl    %r8d, (%rdi,%rax,4)
    ret

    .bss
    .align  4
pairs_potions:
    .zero   400000
    .align  4
pairs_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits