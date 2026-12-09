; LeetCode 3992. Rearrange String to Avoid Character Pair
; char *rearrangeString(char *s, char x, char y)
; 要求所有 y 都在所有 x 之前：先输出全部 y，再输出其余非 x 字符，最后输出全部 x。
;
; System V AMD64 ABI: rdi = s, sil = x, dl = y

default rel

section .bss
align 8
rs_buf:  resb 10005

section .text
global rearrangeString
rearrangeString:
    push    rbx
    push    rbp
    push    r12

    mov     r12, rdi                ; s
    movzx   ebp, sil                ; x
    movzx   ebx, dl                 ; y
    lea     r8, [rel rs_buf]
    xor     r9d, r9d                ; 输出长度

    ; 第一遍：输出所有 y
    xor     ecx, ecx
.p1:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .p2init
    cmp     eax, ebx
    jne     .p1next
    movsxd  rdx, r9d
    mov     [r8 + rdx], al
    inc     r9d
.p1next:
    inc     ecx
    jmp     .p1

    ; 第二遍：输出非 x 且非 y
.p2init:
    xor     ecx, ecx
.p2:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .p3init
    cmp     eax, ebp
    je      .p2next
    cmp     eax, ebx
    je      .p2next
    movsxd  rdx, r9d
    mov     [r8 + rdx], al
    inc     r9d
.p2next:
    inc     ecx
    jmp     .p2

    ; 第三遍：输出所有 x
.p3init:
    xor     ecx, ecx
.p3:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .done
    cmp     eax, ebp
    jne     .p3next
    movsxd  rdx, r9d
    mov     [r8 + rdx], al
    inc     r9d
.p3next:
    inc     ecx
    jmp     .p3
.done:
    movsxd  rax, r9d
    mov     byte [r8 + rax], 0
    mov     rax, r8
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits