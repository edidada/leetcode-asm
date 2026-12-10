# LeetCode 1996. The Number of Weak Characters in the Game
# int numberOfWeakCharacters(int **properties, int propertiesSize, int *propertiesColSize)
# 把每个角色编码成可排序的 64 位 key（攻击降序、防御升序），
# 排序后从强到弱扫描并维护已出现的最大防御值。
#
# System V AMD64 ABI: rdi = properties, esi = propertiesSize, rdx = propertiesColSize

    .text
    .globl  numberOfWeakCharacters
    .type   numberOfWeakCharacters, @function
numberOfWeakCharacters:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # properties
    movl    %esi, %r12d             # n
    leaq    weak_keys(%rip), %r13
    xorl    %ecx, %ecx

.Lwc_build_keys:
    cmpl    %r12d, %ecx
    jge     .Lwc_sorted
    movq    (%rbx,%rcx,8), %rax
    movslq  (%rax), %rdx            # attack
    shlq    $32, %rdx
    movl    $100000, %r8d
    subl    4(%rax), %r8d           # 100000 - defense
    orq     %r8, %rdx
    movq    %rdx, (%r13,%rcx,8)
    incl    %ecx
    jmp     .Lwc_build_keys

.Lwc_sorted:
    movq    %r13, %rdi
    movl    %r12d, %esi
    call    .Lu64_sort

    xorl    %r8d, %r8d              # weak count
    xorl    %r9d, %r9d              # max defense seen
    movl    %r12d, %ecx
    decl    %ecx                    # i = n - 1

.Lwc_sweep:
    testl   %ecx, %ecx
    js      .Lwc_done
    movq    (%r13,%rcx,8), %rax
    movl    %eax, %edx              # 100000 - defense
    movl    $100000, %r11d
    subl    %edx, %r11d             # defense
    cmpl    %r9d, %r11d
    jge     .Lwc_update
    incl    %r8d
.Lwc_update:
    cmpl    %r9d, %r11d
    jle     .Lwc_next
    movl    %r11d, %r9d
.Lwc_next:
    decl    %ecx
    jmp     .Lwc_sweep

.Lwc_done:
    movl    %r8d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numberOfWeakCharacters, .-numberOfWeakCharacters

# void u64_sift(unsigned long long *a, int start, int end)
.Lu64_sift:
    movl    %esi, %eax
    movq    (%rdi,%rax,8), %r8
.Lus_loop:
    leal    1(%rax,%rax), %ecx
    cmpl    %edx, %ecx
    jge     .Lus_place
    leal    1(%rcx), %r9d
    cmpl    %edx, %r9d
    jge     .Lus_no_right
    movq    (%rdi,%rcx,8), %r10
    movq    (%rdi,%r9,8), %r11
    cmpq    %r10, %r11
    jbe     .Lus_no_right
    movl    %r9d, %ecx
.Lus_no_right:
    movq    (%rdi,%rcx,8), %r10
    cmpq    %r10, %r8
    jae     .Lus_place
    movq    %r10, (%rdi,%rax,8)
    movl    %ecx, %eax
    jmp     .Lus_loop
.Lus_place:
    movq    %r8, (%rdi,%rax,8)
    ret

# void u64_sort(unsigned long long *a, int n)
.Lu64_sort:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx
    movl    %esi, %r12d
    cmpl    $2, %r12d
    jl      .Lus_done
    movl    %r12d, %r13d
    shrl    $1, %r13d
    decl    %r13d
.Lus_build:
    movq    %rbx, %rdi
    movl    %r13d, %esi
    movl    %r12d, %edx
    call    .Lu64_sift
    decl    %r13d
    jns     .Lus_build
    movl    %r12d, %r13d
    decl    %r13d
.Lus_extract:
    movq    (%rbx), %rax
    movq    (%rbx,%r13,8), %rcx
    movq    %rcx, (%rbx)
    movq    %rax, (%rbx,%r13,8)
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %r13d, %edx
    call    .Lu64_sift
    decl    %r13d
    jnz     .Lus_extract
.Lus_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  8
weak_keys:
    .zero   800000

    .section .note.GNU-stack,"",@progbits