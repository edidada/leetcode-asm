# LeetCode 49. Group Anagrams
# char ***groupAnagrams(char **strs, int strsSize, int *returnSize, int **returnColumnSizes)

    .bss
    .align 8
.Lga_gsig:
    .zero 26624
.Lga_cnt:
    .zero 1024
.Lga_items:
    .zero 262144
.Lga_g:
    .zero 4
.Lga_out:
    .zero 8
.Lga_cols:
    .zero 8
.Lga_idx:
    .zero 4
.Lga_curcnt:
    .zero 4

    .text
    .globl groupAnagrams
    .type groupAnagrams, @function
groupAnagrams:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $128, %rsp

    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    movq    %rcx, %r15
    xorl    %r9d, %r9d
    xorl    %r10d, %r10d
.Lga_i:
    cmpl    %r13d, %r9d
    jge     .Lga_build
    leaq    (%rsp), %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    rep stosl
    movslq  %r9d, %rcx
    movq    (%r12,%rcx,8), %rsi
.Lga_p:
    movzbl  (%rsi), %edx
    testb   %dl, %dl
    jz      .Lga_pd
    subl    $97, %edx
    movslq  %edx, %rdx
    incl    (%rsp,%rdx,4)
    incq    %rsi
    jmp     .Lga_p
.Lga_pd:
    xorl    %ecx, %ecx
.Lga_gloop:
    cmpl    %r10d, %ecx
    jge     .Lga_newg
    movl    %ecx, %eax
    imull   $104, %eax, %eax
    leaq    .Lga_gsig(%rip), %rsi
    addq    %rax, %rsi
    xorl    %edx, %edx
.Lga_cmp:
    cmpl    $26, %edx
    jge     .Lga_found
    movl    (%rsp,%rdx,4), %eax
    movl    (%rsi,%rdx,4), %ebx
    cmpl    %ebx, %eax
    jne     .Lga_nextg
    incl    %edx
    jmp     .Lga_cmp
.Lga_nextg:
    incl    %ecx
    jmp     .Lga_gloop
.Lga_found:
    movl    %ecx, %r11d
    jmp     .Lga_append
.Lga_newg:
    movl    %r10d, %eax
    imull   $104, %eax, %eax
    leaq    .Lga_gsig(%rip), %rsi
    addq    %rax, %rsi
    xorl    %edx, %edx
.Lga_ncp:
    cmpl    $26, %edx
    jge     .Lga_ncpd
    movl    (%rsp,%rdx,4), %eax
    movl    %eax, (%rsi,%rdx,4)
    incl    %edx
    jmp     .Lga_ncp
.Lga_ncpd:
    leaq    .Lga_cnt(%rip), %rdi
    movslq  %r10d, %rax
    movl    $0, (%rdi,%rax,4)
    movl    %r10d, %r11d
    incl    %r10d
.Lga_append:
    leaq    .Lga_cnt(%rip), %rdi
    movslq  %r11d, %rax
    movl    (%rdi,%rax,4), %edx
    imull   $128, %r11d, %eax
    addl    %edx, %eax
    movslq  %eax, %rax
    leaq    .Lga_items(%rip), %rsi
    movslq  %r9d, %rcx
    movq    (%r12,%rcx,8), %rdx
    movq    %rdx, (%rsi,%rax,8)
    leaq    .Lga_cnt(%rip), %rdi
    movslq  %r11d, %rax
    incl    (%rdi,%rax,4)
    incl    %r9d
    jmp     .Lga_i

.Lga_build:
    movl    %r10d, .Lga_g(%rip)
    movl    %r10d, %edi
    shll    $3, %edi
    testl   %edi, %edi
    jnz     .Lga_m1
    movl    $8, %edi
.Lga_m1:
    call    malloc@PLT
    movq    %rax, .Lga_out(%rip)
    movl    .Lga_g(%rip), %edi
    shll    $2, %edi
    testl   %edi, %edi
    jnz     .Lga_m2
    movl    $4, %edi
.Lga_m2:
    call    malloc@PLT
    movq    %rax, .Lga_cols(%rip)
    movl    $0, .Lga_idx(%rip)
.Lga_gb:
    movl    .Lga_idx(%rip), %eax
    cmpl    .Lga_g(%rip), %eax
    jge     .Lga_fill
    leaq    .Lga_cnt(%rip), %rdi
    movslq  %eax, %rcx
    movl    (%rdi,%rcx,4), %edx
    movl    %edx, .Lga_curcnt(%rip)
    movl    %edx, %edi
    shll    $3, %edi
    testl   %edi, %edi
    jnz     .Lga_m3
    movl    $8, %edi
.Lga_m3:
    call    malloc@PLT
    movq    %rax, %rdi
    movq    .Lga_out(%rip), %rdx
    movl    .Lga_idx(%rip), %ecx
    movslq  %ecx, %rcx
    movq    %rdi, (%rdx,%rcx,8)
    movq    .Lga_cols(%rip), %rdx
    movl    .Lga_curcnt(%rip), %esi
    movl    %esi, (%rdx,%rcx,4)
    movl    .Lga_idx(%rip), %r8d
    imull   $128, %r8d, %r8d
    leaq    .Lga_items(%rip), %rsi
    xorl    %ecx, %ecx
.Lga_icp:
    cmpl    .Lga_curcnt(%rip), %ecx
    jge     .Lga_icpd
    movl    %r8d, %eax
    addl    %ecx, %eax
    movslq  %eax, %rax
    movq    (%rsi,%rax,8), %rdx
    movslq  %ecx, %rax
    movq    %rdx, (%rdi,%rax,8)
    incl    %ecx
    jmp     .Lga_icp
.Lga_icpd:
    incl    .Lga_idx(%rip)
    jmp     .Lga_gb

.Lga_fill:
    movl    .Lga_g(%rip), %eax
    movl    %eax, (%r14)
    movq    .Lga_cols(%rip), %rax
    movq    %rax, (%r15)
    movq    .Lga_out(%rip), %rax

    addq    $128, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size groupAnagrams, .-groupAnagrams

    .section .note.GNU-stack,"",@progbits
