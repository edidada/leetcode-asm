; LeetCode 1078. Occurrences After Bigram
; char **findOcurrences(char *text, char *first, char *second, int *returnSize)
; 先把 text 切成词表（指针 + 长度），再找连续三元组 (first, second, x)，把 x 拷入字符池。
;
; System V AMD64 ABI: rdi = text, rsi = first, rdx = second, rcx = returnSize

default rel

%define MAXW 500

section .bss
align 8
ob_wp:  resq MAXW
ob_wl:  resd MAXW
ob_n:   resd 1
ob_ans: resq MAXW
ob_pool: resb 4000

section .text
global findOcurrences
findOcurrences:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    push    rcx                     ; 暂存 returnSize

    mov     r13, rsi                ; first
    mov     r14, rdx                ; second
    lea     r12, [rel ob_wp]        ; 词指针数组
    lea     r15, [rel ob_wl]        ; 词长度数组
    lea     r10, [rel ob_ans]       ; 答案数组

    mov     rsi, rdi                ; text
    mov     rdi, r12
    mov     rdx, r15
    mov     dword [rel ob_n], 0
    call    tokenize2

    lea     rbx, [rel ob_pool]
    xor     r11d, r11d              ; 答案个数
    xor     ebp, ebp                ; i
.loop:
    mov     eax, [rel ob_n]
    sub     eax, 2
    cmp     ebp, eax
    jge     .done

    movsxd  rax, ebp
    mov     rsi, [r12 + rax*8]
    mov     r8d, [r15 + rax*4]
    call    streq
    test    eax, eax
    jz      .next

    movsxd  rax, ebp
    inc     rax
    mov     rsi, [r12 + rax*8]
    mov     r8d, [r15 + rax*4]
    call    streq2
    test    eax, eax
    jz      .next

    mov     r9, rbx                 ; 记录起点
    movsxd  rax, ebp
    add     rax, 2
    mov     rsi, [r12 + rax*8]
    mov     r8d, [r15 + rax*4]
    xor     ecx, ecx
.cp:
    cmp     ecx, r8d
    jge     .cpend
    movzx   eax, byte [rsi + rcx]
    mov     [rbx], al
    inc     rbx
    inc     ecx
    jmp     .cp
.cpend:
    mov     byte [rbx], 0
    inc     rbx
    movsxd  rax, r11d
    mov     [r10 + rax*8], r9
    inc     r11d
.next:
    inc     ebp
    jmp     .loop
.done:
    pop     rcx
    mov     [rcx], r11d
    mov     rax, r10
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; tokenize2：rsi = 字符串，rdi = 指针数组，rdx = 长度数组，词数写在 ob_n
tokenize2:
    push    rbx
    xor     ecx, ecx                ; 词起点
    xor     r8d, r8d                ; 扫描位置
.tc:
    movzx   eax, byte [rsi + r8]
    test    eax, eax
    jz      .te
    cmp     eax, ' '
    je      .ts
    inc     r8d
    jmp     .tc
.ts:
    mov     ebx, [rel ob_n]
    movsxd  rax, ebx
    lea     r9, [rsi + rcx]
    mov     [rdi + rax*8], r9
    mov     r9d, r8d
    sub     r9d, ecx
    mov     [rdx + rax*4], r9d
    inc     ebx
    mov     [rel ob_n], ebx
    lea     ecx, [r8d + 1]
    inc     r8d
    jmp     .tc
.te:
    cmp     r8d, ecx
    jle     .td
    mov     ebx, [rel ob_n]
    movsxd  rax, ebx
    lea     r9, [rsi + rcx]
    mov     [rdi + rax*8], r9
    mov     r9d, r8d
    sub     r9d, ecx
    mov     [rdx + rax*4], r9d
    inc     ebx
    mov     [rel ob_n], ebx
.td:
    pop     rbx
    ret

; streq：rsi = 词指针，r8d = 词长；与 r13（first）比较，返回 eax=1/0
streq:
    xor     ecx, ecx
.se:
    cmp     ecx, r8d
    jge     .sok
    movzx   eax, byte [r13 + rcx]
    test    eax, eax
    jz      .sno
    movzx   edx, byte [rsi + rcx]
    cmp     eax, edx
    jne     .sno
    inc     ecx
    jmp     .se
.sok:
    cmp     byte [r13 + rcx], 0
    jne     .sno
    mov     eax, 1
    ret
.sno:
    xor     eax, eax
    ret

; streq2：与 r14（second）比较
streq2:
    xor     ecx, ecx
.se2:
    cmp     ecx, r8d
    jge     .sok2
    movzx   eax, byte [r14 + rcx]
    test    eax, eax
    jz      .sno2
    movzx   edx, byte [rsi + rcx]
    cmp     eax, edx
    jne     .sno2
    inc     ecx
    jmp     .se2
.sok2:
    cmp     byte [r14 + rcx], 0
    jne     .sno2
    mov     eax, 1
    ret
.sno2:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits