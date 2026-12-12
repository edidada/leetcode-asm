; LeetCode 90. Subsets II
; int **subsetsWithDup(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)

default rel

%define MAXN 16
%define MAXRES 4096

section .bss
align 8
sb_a:    resd MAXN
sb_n:    resd 1
sb_cnt:  resd 1
sb_path: resd MAXN
sb_buf:  resd MAXRES * MAXN
sb_out:  resq MAXRES
sb_cols: resd MAXRES

section .text

; void s2_rec(int start, int depth)
s2_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r14d, edi                ; start
    mov     r15d, esi                ; depth

    ; emit current path
    mov     eax, [rel sb_cnt]
    imul    eax, eax, MAXN
    lea     rdx, [rel sb_buf]
    movsxd  rax, eax
    lea     rdx, [rdx + rax*4]
    xor     ecx, ecx
.emit:
    cmp     ecx, r15d
    jge     .emit_done
    lea     rax, [rel sb_path]
    movsxd  rbx, ecx
    mov     r8d, [rax + rbx*4]
    mov     [rdx + rbx*4], r8d
    inc     ecx
    jmp     .emit
.emit_done:
    mov     eax, [rel sb_cnt]
    lea     rcx, [rel sb_out]
    movsxd  rbx, eax
    mov     [rcx + rbx*8], rdx
    lea     rcx, [rel sb_cols]
    mov     [rcx + rbx*4], r15d
    inc     eax
    mov     [rel sb_cnt], eax

    mov     r12d, r14d
    mov     r13d, [rel sb_n]
.loop:
    cmp     r12d, r13d
    jge     .ret
    cmp     r12d, r14d
    jle     .nodupe
    lea     rcx, [rel sb_a]
    movsxd  rdx, r12d
    mov     eax, [rcx + rdx*4]
    movsxd  rdx, r12d
    cmp     eax, [rcx + rdx*4 - 4]
    je      .next
.nodupe:
    lea     rcx, [rel sb_a]
    movsxd  rdx, r12d
    mov     eax, [rcx + rdx*4]
    lea     rcx, [rel sb_path]
    movsxd  rdx, r15d
    mov     [rcx + rdx*4], eax
    lea     edi, [r12d + 1]
    lea     esi, [r15d + 1]
    call    s2_rec
.next:
    inc     r12d
    jmp     .loop
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global subsetsWithDup
subsetsWithDup:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r14, rdi                 ; nums
    mov     r15d, esi                ; n
    mov     r12, rdx                 ; returnSize
    mov     r13, rcx                 ; returnColumnSizes

    lea     rbx, [rel sb_a]
    xor     ecx, ecx
.cp:
    cmp     ecx, r15d
    jge     .sort
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp

.sort:
    mov     ecx, 1
.so:
    cmp     ecx, r15d
    jge     .sorted
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     r8d, ecx
.si:
    test    r8d, r8d
    jz      .sins
    movsxd  r9, r8d
    cmp     [rbx + r9*4 - 4], edx
    jle     .sins
    mov     r10d, [rbx + r9*4 - 4]
    mov     [rbx + r9*4], r10d
    dec     r8d
    jmp     .si
.sins:
    movsxd  r9, r8d
    mov     [rbx + r9*4], edx
    inc     ecx
    jmp     .so
.sorted:

    mov     [rel sb_n], r15d
    mov     dword [rel sb_cnt], 0
    xor     edi, edi
    xor     esi, esi
    call    s2_rec

    mov     eax, [rel sb_cnt]
    mov     [r12], eax
    lea     rcx, [rel sb_cols]
    mov     [r13], rcx
    lea     rax, [rel sb_out]

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
