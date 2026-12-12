; LeetCode 93. Restore IP Addresses
; char **restoreIpAddresses(char *s, int *returnSize)

default rel

%define MAXRES 64

section .bss
align 8
sb_s:    resq 1
sb_len:  resd 1
sb_cnt:  resd 1
sb_clen: resd 1
sb_cur:  resb 24
sb_buf:  resb MAXRES * 24
sb_res:  resq MAXRES

section .text

; void r93_rec(int pos, int part)
r93_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                ; pos
    mov     r13d, esi                ; part
    mov     r15d, [rel sb_clen]

    cmp     r13d, 4
    jne     .not_end
    cmp     r12d, [rel sb_len]
    jne     .ret
    ; emit sb_cur into buffer
    lea     rax, [rel sb_cur]
    movsxd  rcx, r15d
    mov     byte [rax + rcx], 0
    mov     eax, [rel sb_cnt]
    imul    eax, eax, 24
    lea     rdi, [rel sb_buf]
    movsxd  rax, eax
    add     rdi, rax
    lea     rsi, [rel sb_cur]
    mov     ecx, r15d
    inc     ecx
    rep movsb

    mov     eax, [rel sb_cnt]
    imul    edx, eax, 24
    lea     rcx, [rel sb_buf]
    movsxd  rdx, edx
    add     rcx, rdx
    lea     rdx, [rel sb_res]
    movsxd  rax, eax
    mov     [rdx + rax*8], rcx
    inc     eax
    mov     [rel sb_cnt], eax
    jmp     .ret

.not_end:
    mov     r8d, [rel sb_len]
    sub     r8d, r12d                ; remaining digits
    mov     r9d, 4
    sub     r9d, r13d                ; parts left
    cmp     r8d, r9d
    jl      .ret
    lea     eax, [r9d + r9d*2]
    cmp     r8d, eax
    jg      .ret

    mov     r14d, 1                  ; k = digits in this part
.digit:
    cmp     r14d, 3
    jg      .ret
    lea     eax, [r12d + r14d]
    cmp     eax, [rel sb_len]
    jg      .ret
    cmp     r14d, 1
    jle     .value
    mov     rcx, [rel sb_s]
    movsxd  rax, r12d
    cmp     byte [rcx + rax], 48
    je      .nextk
.value:
    xor     ebx, ebx                 ; build value
    xor     r8d, r8d                 ; j
.vloop:
    cmp     r8d, r14d
    jge     .vdone
    imul    ebx, ebx, 10
    mov     rcx, [rel sb_s]
    mov     eax, r12d
    add     eax, r8d
    movsxd  rax, eax
    movzx   edx, byte [rcx + rax]
    sub     edx, 48
    add     ebx, edx
    inc     r8d
    jmp     .vloop
.vdone:
    cmp     ebx, 255
    jg      .ret
    ; append digits
    xor     r8d, r8d
.al:
    cmp     r8d, r14d
    jge     .ald
    mov     eax, [rel sb_clen]
    lea     rcx, [rel sb_cur]
    movsxd  rdx, eax
    mov     rcx, [rel sb_s]
    mov     eax, r12d
    add     eax, r8d
    movsxd  rax, eax
    movzx   edx, byte [rcx + rax]
    mov     eax, [rel sb_clen]
    lea     rcx, [rel sb_cur]
    movsxd  rax, eax
    mov     [rcx + rax], dl
    inc     eax
    mov     [rel sb_clen], eax
    inc     r8d
    jmp     .al
.ald:
    cmp     r13d, 3
    jge     .nodot
    mov     eax, [rel sb_clen]
    lea     rcx, [rel sb_cur]
    movsxd  rdx, eax
    mov     byte [rcx + rdx], 46
    inc     eax
    mov     [rel sb_clen], eax
.nodot:
    lea     edi, [r12d + r14d]
    lea     esi, [r13d + 1]
    call    r93_rec
    mov     eax, [rel sb_clen]
    sub     eax, r14d
    cmp     r13d, 3
    jge     .nodot2
    dec     eax
.nodot2:
    mov     [rel sb_clen], eax
.nextk:
    inc     r14d
    jmp     .digit

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global restoreIpAddresses
restoreIpAddresses:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     [rel sb_s], rdi
    mov     r12, rsi

    xor     ecx, ecx
.sl:
    mov     rax, [rel sb_s]
    movsxd  rdx, ecx
    cmp     byte [rax + rdx], 0
    je      .sld
    inc     ecx
    jmp     .sl
.sld:
    mov     [rel sb_len], ecx
    mov     dword [rel sb_cnt], 0
    mov     dword [rel sb_clen], 0

    xor     edi, edi
    xor     esi, esi
    call    r93_rec

    mov     eax, [rel sb_cnt]
    mov     [r12], eax
    lea     rax, [rel sb_res]

    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
