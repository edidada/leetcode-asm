# LeetCode 127. Word Ladder
# int ladderLength(char *beginWord, char *endWord, char **wordList, int wordListSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 按层 BFS，大数组统一经基址寄存器访问（PIE 安全）。

    .bss
    .align 8
q127a:  .zero 40008
q127b:  .zero 40008
vis127: .zero 5001
bw127:  .zero 8
ei127:  .zero 4
cc127:  .zero 4
nc127:  .zero 4
lv127:  .zero 4

    .text
    .globl  ladderLength
    .type   ladderLength, @function
ladderLength:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rsi, %r12
    movq    %rdx, %rbp
    movl    %ecx, %ebx
    movq    %rdi, bw127(%rip)
    leaq    q127a(%rip), %r13
    leaq    q127b(%rip), %r14
    leaq    vis127(%rip), %r15

    movl    $-1, ei127(%rip)
    xorl    %ecx, %ecx
.Lwl_find:
    cmpl    %ebx, %ecx
    jge     .Lwl_find_done
    movq    (%rbp,%rcx,8), %rdi
    movq    %r12, %rsi
    call    .Lwl_streq
    testl   %eax, %eax
    jz      .Lwl_fe_next
    movl    %ecx, ei127(%rip)
    jmp     .Lwl_find_done
.Lwl_fe_next:
    incl    %ecx
    jmp     .Lwl_find
.Lwl_find_done:
    cmpl    $0, ei127(%rip)
    jl      .Lwl_ret0

    xorl    %ecx, %ecx
.Lwl_clr:
    cmpl    %ebx, %ecx
    jge     .Lwl_clr_done
    movb    $0, (%r15,%rcx)
    incl    %ecx
    jmp     .Lwl_clr
.Lwl_clr_done:
    movq    bw127(%rip), %rax
    movq    %rax, (%r13)
    movl    $1, cc127(%rip)
    movl    $1, lv127(%rip)
.Lwl_lvl:
    xorl    %r8d, %r8d
    movl    $0, nc127(%rip)
    movl    cc127(%rip), %r10d
.Lwl_cur:
    cmpl    %r10d, %r8d
    jge     .Lwl_lvl_done
    movq    (%r13,%r8,8), %rdi
    xorl    %ecx, %ecx
.Lwl_scan:
    cmpl    %ebx, %ecx
    jge     .Lwl_scan_done
    cmpb    $0, (%r15,%rcx)
    jne     .Lwl_scan_next
    movq    (%rbp,%rcx,8), %rsi
    call    .Lwl_dist1
    testl   %eax, %eax
    jz      .Lwl_scan_next
    movb    $1, (%r15,%rcx)
    cmpl    ei127(%rip), %ecx
    je      .Lwl_found
    movq    (%rbp,%rcx,8), %rax
    movl    nc127(%rip), %edx
    movq    %rax, (%r14,%rdx,8)
    incl    nc127(%rip)
.Lwl_scan_next:
    incl    %ecx
    jmp     .Lwl_scan
.Lwl_scan_done:
    incl    %r8d
    jmp     .Lwl_cur
.Lwl_lvl_done:
    movl    nc127(%rip), %eax
    testl   %eax, %eax
    jz      .Lwl_ret0
    xorl    %ecx, %ecx
.Lwl_cp:
    cmpl    %eax, %ecx
    jge     .Lwl_cp_done
    movq    (%r14,%rcx,8), %rdx
    movq    %rdx, (%r13,%rcx,8)
    incl    %ecx
    jmp     .Lwl_cp
.Lwl_cp_done:
    movl    nc127(%rip), %eax
    movl    %eax, cc127(%rip)
    incl    lv127(%rip)
    jmp     .Lwl_lvl
.Lwl_found:
    movl    lv127(%rip), %eax
    incl    %eax
    jmp     .Lwl_ret
.Lwl_ret0:
    xorl    %eax, %eax
.Lwl_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

.Lwl_streq:
    pushq   %rcx
    xorl    %ecx, %ecx
.Lwl_se_loop:
    movb    (%rdi,%rcx), %al
    movb    (%rsi,%rcx), %dl
    cmpb    %dl, %al
    jne     .Lwl_se_no
    testb   %al, %al
    jz      .Lwl_se_yes
    incl    %ecx
    jmp     .Lwl_se_loop
.Lwl_se_yes:
    movl    $1, %eax
    popq    %rcx
    ret
.Lwl_se_no:
    xorl    %eax, %eax
    popq    %rcx
    ret

.Lwl_dist1:
    pushq   %rcx
    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lwl_d1_loop:
    movb    (%rdi,%rcx), %dl
    movb    (%rsi,%rcx), %r11b
    testb   %dl, %dl
    jz      .Lwl_d1_end
    cmpb    %r11b, %dl
    je      .Lwl_d1_next
    incl    %eax
    cmpl    $2, %eax
    jge     .Lwl_d1_no
.Lwl_d1_next:
    incl    %ecx
    jmp     .Lwl_d1_loop
.Lwl_d1_end:
    testb   %r11b, %r11b
    jnz     .Lwl_d1_no
    cmpl    $1, %eax
    jne     .Lwl_d1_no
    movl    $1, %eax
    popq    %rcx
    ret
.Lwl_d1_no:
    xorl    %eax, %eax
    popq    %rcx
    ret
    .size   ladderLength, .-ladderLength

    .section .note.GNU-stack,"",@progbits