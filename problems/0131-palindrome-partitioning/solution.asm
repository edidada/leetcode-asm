; LeetCode 131. Palindrome Partitioning
; char ***partition(char *s, int *returnSize, int **returnColumnSizes)
;
; 回溯枚举切分点，用静态区保存行指针与字符串，避免逐次 malloc。

default rel

section .bss
align 8
p131_rows:  resq 32768
p131_cols:  resd 32768
p131_ptrs:  resq 32768 * 16
p131_strs:  resb 32768 * 16 * 17
p131_s:     resq 1
p131_n:     resd 1
p131_cnt:   resd 1
p131_depth: resd 1
p131_st:    resd 16
p131_ln:    resd 16

section .text

global partition
partition:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 16

    mov     [p131_s], rdi
    mov     r12, rsi
    mov     r13, rdx

    xor     eax, eax
.sl:
    cmp     byte [rdi + rax], 0
    je      .sd
    inc     eax
    jmp     .sl
.sd:
    mov     [p131_n], eax
    mov     dword [p131_cnt], 0
    mov     dword [p131_depth], 0

    xor     edi, edi
    call    p131_dfs

    mov     eax, [p131_cnt]
    mov     [r12], eax
    lea     rax, [p131_cols]
    mov     [r13], rax
    lea     rax, [p131_rows]

    add     rsp, 16
    pop     r13
    pop     r12
    pop     rbx
    ret

p131_dfs:
    push    rbp
    mov     rbp, rsp
    push    rbx
    push    r12
    push    r13
    sub     rsp, 8

    mov     r12d, edi
    cmp     r12d, [p131_n]
    jne     .loop

    mov     ecx, [p131_cnt]
    mov     edx, [p131_depth]
    mov     [p131_cols + rcx*4], edx
    mov     r13, rcx
    shl     r13, 4
    lea     rbx, [p131_ptrs]
    lea     rbx, [rbx + r13*8]
    mov     [p131_rows + rcx*8], rbx
    mov     eax, ecx
    imul    eax, eax, 272
    lea     r9, [p131_strs]
    add     r9, rax

    xor     r10d, r10d
.ec:
    cmp     r10d, edx
    jge     .ed
    mov     r11d, [p131_ln + r10*4]
    mov     esi, [p131_st + r10*4]
    mov     rdi, [p131_s]
    add     rdi, rsi
    mov     [rbx + r10*8], r9
    xor     eax, eax
.cp:
    cmp     eax, r11d
    jge     .cpd
    mov     sil, [rdi + rax]
    mov     [r9 + rax], sil
    inc     eax
    jmp     .cp
.cpd:
    mov     byte [r9 + rax], 0
    lea     r9, [r9 + rax + 1]
    inc     r10d
    jmp     .ec
.ed:
    inc     dword [p131_cnt]
    jmp     .ret

.loop:
    mov     ebx, 1
.lp:
    mov     eax, [p131_n]
    sub     eax, r12d
    cmp     ebx, eax
    jg      .ret
    mov     edi, r12d
    mov     esi, ebx
    call    p131_ispal
    test    eax, eax
    jz      .next
    mov     ecx, [p131_depth]
    mov     [p131_st + rcx*4], r12d
    mov     [p131_ln + rcx*4], ebx
    inc     dword [p131_depth]
    lea     edi, [r12 + rbx]
    call    p131_dfs
    dec     dword [p131_depth]
.next:
    inc     ebx
    jmp     .lp

.ret:
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

p131_ispal:
    mov     r8, [p131_s]
    add     r8, rdi
    xor     ecx, ecx
    lea     edx, [rsi - 1]
.l:
    cmp     ecx, edx
    jge     .yes
    mov     al, [r8 + rcx]
    cmp     al, [r8 + rdx]
    jne     .no
    inc     ecx
    dec     edx
    jmp     .l
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits