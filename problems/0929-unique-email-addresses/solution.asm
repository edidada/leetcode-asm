; LeetCode 929. Unique Email Addresses
; int numUniqueEmails(char **emails, int emailsSize)
; 规范本地部分（去 '.'、截断 '+' 之后），域名原样保留，再把规范化结果去重计数。
;
; System V AMD64 ABI: rdi = emails, esi = emailsSize

default rel

section .bss
align 8
ue_store:   resb 100000
ue_off:     resd 1005
ue_len:     resd 1005
ue_tmp:     resb 2100

section .text
global numUniqueEmailAddresses
numUniqueEmailAddresses:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; emails
    mov     r13d, esi               ; n
    lea     r14, [rel ue_store]
    lea     rbx, [rel ue_off]
    lea     r15, [rel ue_len]
    xor     r8d, r8d                ; 已保存条数
    xor     r9d, r9d                ; 存储写入位置
    xor     ecx, ecx

.each:
    cmp     ecx, r13d
    jge     .done
    movsxd  rax, ecx
    mov     rsi, [r12 + rax*8]
    lea     rdi, [rel ue_tmp]
    xor     edx, edx                ; 临时长度
    xor     r10d, r10d

.local:
    movzx   eax, byte [rsi + r10]
    test    eax, eax
    jz      .check
    cmp     eax, 64                 ; '@'
    je      .domain
    cmp     eax, 46                 ; '.'
    je      .lskip
    cmp     eax, 43                 ; '+'
    je      .plus
    movsxd  r11, edx
    mov     [rdi + r11], al
    inc     edx
.lskip:
    inc     r10d
    jmp     .local

.plus:
.skip:
    movzx   eax, byte [rsi + r10]
    cmp     eax, 64
    je      .domain
    inc     r10d
    jmp     .skip

.domain:
    movzx   eax, byte [rsi + r10]
    test    eax, eax
    jz      .check
    movsxd  r11, edx
    mov     [rdi + r11], al
    inc     edx
    inc     r10d
    jmp     .domain

.check:
    xor     r11d, r11d
.cmpentry:
    cmp     r11d, r8d
    jge     .newentry
    movsxd  rax, r11d
    cmp     edx, [r15 + rax*4]
    jne     .cmpnext
    movsxd  r10, [rbx + rax*4]
    add     r10, r14
    xor     esi, esi
.bc:
    cmp     esi, edx
    jge     .dup
    lea     rdi, [rel ue_tmp]
    movzx   ebp, byte [rdi + rsi]
    movzx   eax, byte [r10 + rsi]
    cmp     ebp, eax
    jne     .cmpnext
    inc     esi
    jmp     .bc
.dup:
    jmp     .nextmail

.cmpnext:
    inc     r11d
    jmp     .cmpentry

.newentry:
    movsxd  rax, r8d
    mov     [rbx + rax*4], r9d
    mov     [r15 + rax*4], edx
    xor     esi, esi
.st:
    cmp     esi, edx
    jge     .stored
    lea     rdi, [rel ue_tmp]
    movzx   eax, byte [rdi + rsi]
    movsxd  r10, r9d
    add     r10, r14
    mov     [r10 + rsi], al
    inc     esi
    jmp     .st
.stored:
    add     r9d, edx
    inc     r8d

.nextmail:
    inc     ecx
    jmp     .each

.done:
    mov     eax, r8d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits