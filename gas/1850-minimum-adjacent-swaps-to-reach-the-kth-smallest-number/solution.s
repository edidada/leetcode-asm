# LeetCode 1850. Minimum Adjacent Swaps to Reach the K-th Smallest Number
# int getMinSwaps(char *num, int k)
# 先对 num 连续求 k 次下一个排列得到目标串，再贪心地把原串逐位匹配到目标串，
# 每次找到目标位置上的字符并冒泡左移，移动次数即为最少相邻交换数。
#
# System V AMD64 ABI: rdi = num, esi = k

    .text
    .globl  getMinSwaps
    .type   getMinSwaps, @function
getMinSwaps:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12              # 原串
    movl    %esi, %r13d             # k
    leaq    swap_buf(%rip), %r14

    xorl    %ecx, %ecx
.Lgs_copy:
    movb    (%r12,%rcx), %al
    movb    %al, (%r14,%rcx)
    testb   %al, %al
    jz      .Lgs_copied
    incl    %ecx
    jmp     .Lgs_copy
.Lgs_copied:

    movl    %r13d, %ebx
.Lgs_perm:
    testl   %ebx, %ebx
    jz      .Lgs_count
    movq    %r14, %rdi
    call    .Lnext_perm
    decl    %ebx
    jmp     .Lgs_perm

.Lgs_count:
    xorl    %r15d, %r15d
.Lgs_len:
    cmpb    $0, (%r14,%r15)
    je      .Lgs_outer_init
    incl    %r15d
    jmp     .Lgs_len

.Lgs_outer_init:
    xorl    %r8d, %r8d              # i
    xorl    %r9d, %r9d              # 交换次数
.Lgs_outer:
    cmpl    %r15d, %r8d
    jge     .Lgs_done
    movb    (%r12,%r8), %al         # 原串当前字符
    movl    %r8d, %ecx
.Lgs_findj:
    cmpb    %al, (%r14,%rcx)
    je      .Lgs_found
    incl    %ecx
    jmp     .Lgs_findj
.Lgs_found:
    movl    %ecx, %edx
.Lgs_bubble:
    cmpl    %r8d, %edx
    jle     .Lgs_nexti
    movb    -1(%r14,%rdx), %r10b
    movb    (%r14,%rdx), %r11b
    movb    %r11b, -1(%r14,%rdx)
    movb    %r10b, (%r14,%rdx)
    decl    %edx
    incl    %r9d
    jmp     .Lgs_bubble
.Lgs_nexti:
    incl    %r8d
    jmp     .Lgs_outer

.Lgs_done:
    movl    %r9d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   getMinSwaps, .-getMinSwaps

# void next_perm(char *a)  原地求下一个字典序排列
.Lnext_perm:
    xorl    %r8d, %r8d
.Lnp_len:
    cmpb    $0, (%rdi,%r8)
    je      .Lnp_got
    incl    %r8d
    jmp     .Lnp_len
.Lnp_got:
    leal    -2(%r8), %edx           # i
.Lnp_find_i:
    testl   %edx, %edx
    js      .Lnp_done
    movb    (%rdi,%rdx), %al
    cmpb    1(%rdi,%rdx), %al
    jl      .Lnp_found_i
    decl    %edx
    jmp     .Lnp_find_i
.Lnp_found_i:
    leal    -1(%r8), %ecx           # j
.Lnp_find_j:
    movb    (%rdi,%rcx), %al
    cmpb    (%rdi,%rdx), %al
    jg      .Lnp_swap
    decl    %ecx
    jmp     .Lnp_find_j
.Lnp_swap:
    movb    (%rdi,%rdx), %al
    movb    (%rdi,%rcx), %r9b
    movb    %r9b, (%rdi,%rdx)
    movb    %al, (%rdi,%rcx)
    leal    1(%rdx), %eax           # l
    leal    -1(%r8), %ecx           # r
.Lnp_rev:
    cmpl    %ecx, %eax
    jge     .Lnp_done
    movb    (%rdi,%rax), %r9b
    movb    (%rdi,%rcx), %r10b
    movb    %r10b, (%rdi,%rax)
    movb    %r9b, (%rdi,%rcx)
    incl    %eax
    decl    %ecx
    jmp     .Lnp_rev
.Lnp_done:
    ret

    .bss
swap_buf:
    .zero   1002

    .section .note.GNU-stack,"",@progbits