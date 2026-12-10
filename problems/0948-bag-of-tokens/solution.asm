; LeetCode 948. Bag of Tokens
; int bagOfTokensScore(int* tokens, int tokensSize, int power)
;
; 排序后双指针：能量够就正面朝上换分（花最小能量），否则若有分就背面朝上换能量（拿最大能量）。

section .text
global bagOfTokensScore
bagOfTokensScore:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx          ; power

    ; 插入排序
    mov     ecx, 1
.si:
    cmp     ecx, r12d
    jge     .sid
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]     ; 待插入值
    mov     r8d, ecx
    dec     r8d
.sj:
    test    r8d, r8d
    js      .place
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]
    cmp     r9d, edx
    jle     .place
    mov     edx, edx
    mov     eax, r8d
    inc     eax
    movsxd  rax, eax
    mov     [rbx + rax*4], r9d
    dec     r8d
    jmp     .sj
.place:
    mov     eax, r8d
    inc     eax
    movsxd  rax, eax
    mov     [rbx + rax*4], edx
    inc     ecx
    jmp     .si
.sid:
    xor     r14d, r14d         ; score
    xor     r15d, r15d         ; best
    xor     r8d, r8d           ; 左指针
    mov     r9d, r12d
    dec     r9d                ; 右指针
.loop:
    cmp     r8d, r9d
    jg      .done
    movsxd  rax, r8d
    mov     edx, [rbx + rax*4]
    cmp     r13d, edx
    jl      .down
    sub     r13d, edx
    inc     r14d
    inc     r8d
    cmp     r14d, r15d
    jle     .loop
    mov     r15d, r14d
    jmp     .loop
.down:
    test    r14d, r14d
    jz      .done
    cmp     r8d, r9d
    jge     .done
    movsxd  rax, r9d
    mov     edx, [rbx + rax*4]
    add     r13d, edx
    dec     r14d
    dec     r9d
    jmp     .loop
.done:
    cmp     r14d, r15d
    jle     .ret
    mov     r15d, r14d
.ret:
    mov     eax, r15d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits