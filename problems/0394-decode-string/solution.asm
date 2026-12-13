; LeetCode 394. Decode String
; char *decodeString(char *s)
; 递归下降：数字后接 [ ... ]，把括号内解出的片段重复 k 次追加到全局输出缓冲。
;
; 全局游标 pos394 指向当前待处理字符；dec394 在 ']' 或串尾处返回。

default rel

section .text
global decodeString
decodeString:
    mov     [rel sptr394], rdi
    mov     dword [rel pos394], 0
    mov     dword [rel olen394], 0
    call    dec394
    mov     ecx, [rel olen394]
    lea     rdx, [rel out394]
    mov     byte [rdx + rcx], 0
    mov     rax, rdx
    ret

dec394:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
.loop:
    mov     ecx, [rel pos394]
    mov     rsi, [rel sptr394]
    movzx   eax, byte [rsi + rcx]
    test    al, al
    jz      .ret
    cmp     al, ']'
    je      .ret
    cmp     al, '0'
    jb      .literal
    cmp     al, '9'
    ja      .literal
    xor     r12d, r12d
.dig:
    movzx   eax, byte [rsi + rcx]
    cmp     al, '0'
    jb      .digdone
    cmp     al, '9'
    ja      .digdone
    imul    r12d, r12d, 10
    movzx   eax, al
    sub     eax, '0'
    add     r12d, eax
    inc     ecx
    jmp     .dig
.digdone:
    inc     ecx
    mov     [rel pos394], ecx
    mov     r13d, [rel olen394]
    call    dec394
    mov     ecx, [rel pos394]
    mov     rsi, [rel sptr394]
    cmp     byte [rsi + rcx], ']'
    jne     .nobr
    inc     ecx
    mov     [rel pos394], ecx
.nobr:
    mov     r14d, [rel olen394]
    sub     r14d, r13d
    dec     r12d
.rep:
    test    r12d, r12d
    jle     .loop
    xor     ebx, ebx
.cpy:
    cmp     ebx, r14d
    jge     .cpyd
    mov     rax, r13
    add     rax, rbx
    lea     rdi, [rel out394]
    movzx   edx, byte [rdi + rax]
    mov     ecx, [rel olen394]
    mov     [rdi + rcx], dl
    inc     dword [rel olen394]
    inc     ebx
    jmp     .cpy
.cpyd:
    dec     r12d
    jmp     .rep
.literal:
    mov     edx, [rel olen394]
    lea     rdi, [rel out394]
    mov     [rdi + rdx], al
    inc     edx
    mov     [rel olen394], edx
    inc     ecx
    mov     [rel pos394], ecx
    jmp     .loop
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .bss
sptr394: resq 1
pos394:  resd 1
olen394: resd 1
out394:  resb 100002

section .note.GNU-stack noalloc noexec nowrite progbits