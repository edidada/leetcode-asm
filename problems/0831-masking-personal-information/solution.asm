; LeetCode 831. Masking Personal Information
; char* maskPII(char* s)
;
; 含 '@' 按邮箱：整体小写，本地部分首尾字符保留、中间 5 个 '*'
; 否则按电话：只取数字，按位数选国家码前缀，末尾保留 4 位。

%define BUFSZ 128

section .bss
buf: resb BUFSZ
dg:  resb 64

section .text
global maskPII
maskPII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    lea     r14, [rel buf]
    xor     ecx, ecx
.find:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .phone
    cmp     eax, '@'
    je      .email
    inc     ecx
    jmp     .find

.email:
    movzx   eax, byte [rbx]
    cmp     al, 'A'
    jb      .e1
    cmp     al, 'Z'
    ja      .e1
    or      eax, 0x20
.e1:
    mov     [r14], al
    mov     byte [r14 + 1], '*'
    mov     byte [r14 + 2], '*'
    mov     byte [r14 + 3], '*'
    mov     byte [r14 + 4], '*'
    mov     byte [r14 + 5], '*'
    lea     edx, [ecx - 1]
    movsxd  rdx, edx
    movzx   eax, byte [rbx + rdx]
    cmp     al, 'A'
    jb      .e2
    cmp     al, 'Z'
    ja      .e2
    or      eax, 0x20
.e2:
    mov     [r14 + 6], al
    movsxd  r8, ecx
    mov     r12d, 7
.dom:
    movzx   eax, byte [rbx + r8]
    test    eax, eax
    jz      .et
    cmp     al, 'A'
    jb      .e3
    cmp     al, 'Z'
    ja      .e3
    or      eax, 0x20
.e3:
    movsxd  rdx, r12d
    mov     [r14 + rdx], al
    inc     r8
    inc     r12d
    jmp     .dom
.et:
    movsxd  rax, r12d
    mov     byte [r14 + rax], 0
    lea     rax, [rel buf]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

.phone:
    ; 收集所有数字到 dg
    lea     r15, [rel dg]
    xor     ecx, ecx           ; 数字个数
    xor     r8d, r8d
.dig:
    movzx   eax, byte [rbx + r8]
    test    eax, eax
    jz      .dig_done
    cmp     eax, '0'
    jb      .dn
    cmp     eax, '9'
    ja      .dn
    movsxd  rdx, ecx
    mov     [r15 + rdx], al
    inc     ecx
.dn:
    inc     r8d
    jmp     .dig
.dig_done:
    mov     r13d, ecx          ; 数字总数
    xor     edx, edx           ; 输出位置
    cmp     r13d, 10
    jne     .p11
    mov     byte [r14], '*'
    mov     byte [r14 + 1], '*'
    mov     byte [r14 + 2], '*'
    mov     byte [r14 + 3], '-'
    mov     byte [r14 + 4], '*'
    mov     byte [r14 + 5], '*'
    mov     byte [r14 + 6], '*'
    mov     byte [r14 + 7], '-'
    mov     edx, 8
    jmp     .last4
.p11:
    cmp     r13d, 11
    jne     .p12
    mov     byte [r14], '+'
    mov     byte [r14 + 1], '*'
    mov     byte [r14 + 2], '-'
    mov     byte [r14 + 3], '*'
    mov     byte [r14 + 4], '*'
    mov     byte [r14 + 5], '*'
    mov     byte [r14 + 6], '-'
    mov     byte [r14 + 7], '*'
    mov     byte [r14 + 8], '*'
    mov     byte [r14 + 9], '*'
    mov     byte [r14 + 10], '-'
    mov     edx, 11
    jmp     .last4
.p12:
    cmp     r13d, 12
    jne     .p13
    mov     byte [r14], '+'
    mov     byte [r14 + 1], '*'
    mov     byte [r14 + 2], '*'
    mov     byte [r14 + 3], '-'
    mov     byte [r14 + 4], '*'
    mov     byte [r14 + 5], '*'
    mov     byte [r14 + 6], '*'
    mov     byte [r14 + 7], '-'
    mov     byte [r14 + 8], '*'
    mov     byte [r14 + 9], '*'
    mov     byte [r14 + 10], '*'
    mov     byte [r14 + 11], '-'
    mov     edx, 12
    jmp     .last4
.p13:
    mov     byte [r14], '+'
    mov     byte [r14 + 1], '*'
    mov     byte [r14 + 2], '*'
    mov     byte [r14 + 3], '*'
    mov     byte [r14 + 4], '-'
    mov     byte [r14 + 5], '*'
    mov     byte [r14 + 6], '*'
    mov     byte [r14 + 7], '*'
    mov     byte [r14 + 8], '-'
    mov     byte [r14 + 9], '*'
    mov     byte [r14 + 10], '*'
    mov     byte [r14 + 11], '*'
    mov     byte [r14 + 12], '-'
    mov     edx, 13
.last4:
    ; 追加最后 4 个数字（dg 中顺序保存）
    mov     ecx, r13d
    sub     ecx, 4
    cmp     ecx, 0
    jge     .cp
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .tail0
    movsxd  rax, ecx
    mov     r9b, [r15 + rax]
    movsxd  r11, edx
    mov     [r14 + r11], r9b
    inc     ecx
    inc     edx
    jmp     .cp
.tail0:
    movsxd  rax, edx
    mov     byte [r14 + rax], 0
    lea     rax, [rel buf]
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits