; LeetCode 47. Permutations II
; int **permuteUnique(int *nums, int numsSize, int *returnSize, int **returnColumnSizes)

default rel

%define MAXN 8
%define MAXRES 40320

section .bss
align 8
pu_a:    resd MAXN
pu_used: resb MAXN
pu_path: resd MAXN
pu_n:    resd 1
pu_cnt:  resd 1
pu_buf:  resd MAXRES * MAXN
pu_out:  resq MAXRES
pu_cols: resd MAXRES

section .text

; pu_rec(edi = depth)
pu_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    cmp     r12d, [rel pu_n]
    jne     .rec

    mov     eax, [rel pu_cnt]
    imul    edx, eax, MAXN
    lea     rbx, [rel pu_buf]
    movsxd  rdx, edx
    lea     rbx, [rbx + rdx*4]
    lea     rsi, [rel pu_path]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    mov     eax, [rel pu_cnt]
    lea     rdx, [rel pu_out]
    movsxd  rcx, eax
    mov     [rdx + rcx*8], rbx
    lea     rdx, [rel pu_cols]
    mov     [rdx + rcx*4], r12d
    inc     eax
    mov     [rel pu_cnt], eax
    jmp     .done

.rec:
    xor     r14d, r14d
.i_loop:
    cmp     r14d, [rel pu_n]
    jge     .done
    lea     rax, [rel pu_used]
    movsxd  rcx, r14d
    cmp     byte [rax + rcx], 0
    jne     .i_next
    test    r14d, r14d
    jz      .ok
    lea     rax, [rel pu_a]
    movsxd  rcx, r14d
    mov     edx, [rax + rcx*4]
    cmp     edx, [rax + rcx*4 - 4]
    jne     .ok
    lea     rbx, [rel pu_used]
    cmp     byte [rbx + rcx - 1], 0
    je      .i_next
.ok:
    lea     rax, [rel pu_a]
    movsxd  rcx, r14d
    mov     edx, [rax + rcx*4]
    lea     rbx, [rel pu_path]
    movsxd  rax, r12d
    mov     [rbx + rax*4], edx
    lea     rbx, [rel pu_used]
    mov     byte [rbx + rcx], 1
    mov     edi, r12d
    inc     edi
    call    pu_rec
    lea     rbx, [rel pu_used]
    movsxd  rcx, r14d
    mov     byte [rbx + rcx], 0
.i_next:
    inc     r14d
    jmp     .i_loop

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global permuteUnique
permuteUnique:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     r12d, esi
    mov     r13, rdx
    mov     r14, rcx
    mov     [rel pu_n], r12d
    mov     dword [rel pu_cnt], 0

    lea     rbx, [rel pu_a]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cp_done
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .cp
.cp_done:
    lea     rdi, [rel pu_used]
    xor     eax, eax
    mov     ecx, MAXN
    rep stosb

    mov     ecx, 1
.is_i:
    cmp     ecx, r12d
    jge     .sorted
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    mov     r10d, ecx
    dec     r10d
.is_j:
    test    r10d, r10d
    js      .is_put
    movsxd  rax, r10d
    mov     r11d, [rbx + rax*4]
    cmp     r11d, edx
    jle     .is_put
    mov     [rbx + rax*4 + 4], r11d
    dec     r10d
    jmp     .is_j
.is_put:
    movsxd  rax, r10d
    mov     [rbx + rax*4 + 4], edx
    inc     ecx
    jmp     .is_i
.sorted:
    xor     edi, edi
    call    pu_rec

    mov     eax, [rel pu_cnt]
    mov     [r13], eax
    lea     rax, [rel pu_cols]
    mov     [r14], rax
    lea     rax, [rel pu_out]

    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
