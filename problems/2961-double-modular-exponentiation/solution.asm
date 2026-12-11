; LeetCode 2961. Double Modular Exponentiation
; int* getGoodIndices(int** variables, int variablesSize, int* variablesColSize, int target, int* returnSize)
;
default rel

section .bss
align 4
gg9:    resd 1024
ggn9:   resd 1
ggi9:   resd 1
alignb 8
ggr9:   resq 1

section .text
global getGoodIndices
getGoodIndices:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, ecx
    mov     r14, r8
    lea     r15, [rel gg9]
    mov     dword [rel ggn9], 0
    mov     dword [rel ggi9], 0
.l:
    mov     eax, [rel ggi9]
    cmp     eax, r12d
    jge     .ld
    movsxd  rax, eax
    mov     rdx, [rbx + rax*8]
    mov     [rel ggr9], rdx
    movsxd  rdi, dword [rdx]
    movsxd  rsi, dword [rdx + 4]
    mov     rdx, 10
    call    pm9
    mov     rdi, rax
    mov     rdx, [rel ggr9]
    movsxd  rsi, dword [rdx + 8]
    movsxd  rdx, dword [rdx + 12]
    call    pm9
    movsxd  rdx, r13d
    cmp     rax, rdx
    jne     .nx
    mov     eax, [rel ggn9]
    movsxd  rax, eax
    mov     edx, [rel ggi9]
    mov     [r15 + rax*4], edx
    inc     dword [rel ggn9]
.nx:
    inc     dword [rel ggi9]
    jmp     .l
.ld:
    mov     eax, [rel ggn9]
    mov     [r14], eax
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---- pm9: rax = base^exp mod mod，rdi=base, rsi=exp, rdx=mod ----
pm9:
    mov     r10, rdx
    mov     r9, rsi
    mov     rax, rdi
    xor     edx, edx
    div     r10
    mov     r11, rdx
    mov     rax, 1
.lp:
    test    r9, r9
    jz      .done
    test    r9, 1
    jz      .sq
    imul    rax, r11
    xor     edx, edx
    div     r10
    mov     rax, rdx
.sq:
    imul    r11, r11
    mov     r8, rax
    mov     rax, r11
    xor     edx, edx
    div     r10
    mov     r11, rdx
    mov     rax, r8
    shr     r9, 1
    jmp     .lp
.done:
    xor     edx, edx
    div     r10
    mov     rax, rdx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
