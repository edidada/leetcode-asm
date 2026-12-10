; LeetCode 937. Reorder Data in Log Files
; char** reorderLogFiles(char** logs, int logsSize, int* returnSize)
;
; 字母日志按「内容、标识符」排序放前面，数字日志按原顺序放后面。

%define MAXL 512

section .bss
align 8
out:  resq MAXL
digs: resq MAXL

section .text
; 比较两条字母日志：rdi=a, rsi=b，返回 eax = -1/0/1
cmp_log:
    xor     ecx, ecx
.sa:
    cmp     byte [rdi + rcx], ' '
    je      .sad
    inc     ecx
    jmp     .sa
.sad:
    inc     ecx                ; 指向 a 的内容首字符
    xor     edx, edx
.sb:
    cmp     byte [rsi + rdx], ' '
    je      .sbd
    inc     edx
    jmp     .sb
.sbd:
    inc     edx                ; 指向 b 的内容首字符
.cmpc:
    mov     al, [rdi + rcx]
    cmp     al, [rsi + rdx]
    jb      .less
    ja      .greater
    test    al, al
    jz      .eqc
    inc     ecx
    inc     edx
    jmp     .cmpc
.eqc:
    xor     ecx, ecx
    xor     edx, edx
.id:
    mov     al, [rdi + rcx]
    cmp     al, [rsi + rdx]
    jb      .less
    ja      .greater
    cmp     al, ' '
    je      .eq
    inc     ecx
    inc     edx
    jmp     .id
.eq:
    xor     eax, eax
    ret
.less:
    mov     eax, -1
    ret
.greater:
    mov     eax, 1
    ret

global reorderLogFiles
reorderLogFiles:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi           ; logs
    mov     r12d, esi
    mov     r13, rdx           ; returnSize
    lea     rbp, [rel out]
    lea     r15, [rel digs]
    xor     r14d, r14d         ; 字母日志数
    xor     r9d, r9d           ; 数字日志数
    xor     r8d, r8d           ; i
.classify:
    cmp     r8d, r12d
    jge     .cd
    movsxd  rcx, r8d
    mov     rsi, [rbx + rcx*8]
    xor     ecx, ecx
.fs:
    cmp     byte [rsi + rcx], ' '
    je      .fsd
    inc     ecx
    jmp     .fs
.fsd:
    mov     al, [rsi + rcx + 1]
    cmp     al, '0'
    jb      .letter
    cmp     al, '9'
    jbe     .digit
.letter:
    movsxd  rcx, r14d
    mov     [rbp + rcx*8], rsi
    inc     r14d
    jmp     .next
.digit:
    movsxd  rcx, r9d
    mov     [r15 + rcx*8], rsi
    inc     r9d
.next:
    inc     r8d
    jmp     .classify
.cd:
    mov     [rsp], r9d       ; 保存数字日志数
    ; 选择排序 out[0..r14)
    xor     r8d, r8d           ; i
.oi:
    mov     eax, r14d
    dec     eax
    cmp     r8d, eax
    jge     .oid
    mov     r9d, r8d           ; 最小下标
    mov     r10d, r8d
    inc     r10d
.oj:
    cmp     r10d, r14d
    jge     .ojd
    movsxd  rax, r9d
    mov     rdi, [rbp + rax*8]
    movsxd  rax, r10d
    mov     rsi, [rbp + rax*8]
    call    cmp_log
    test    eax, eax
    jle     .ojn
    mov     r9d, r10d
.ojn:
    inc     r10d
    jmp     .oj
.ojd:
    cmp     r9d, r8d
    je      .osk
    movsxd  rax, r8d
    mov     rdi, [rbp + rax*8]
    movsxd  rax, r9d
    mov     rsi, [rbp + rax*8]
    movsxd  rax, r8d
    mov     [rbp + rax*8], rsi
    movsxd  rax, r9d
    mov     [rbp + rax*8], rdi
.osk:
    inc     r8d
    jmp     .oi
.oid:
    mov     r9d, [rsp]
    ; 追加数字日志
    xor     r8d, r8d
.ap:
    cmp     r8d, r9d
    jge     .apd
    movsxd  rcx, r8d
    mov     rsi, [r15 + rcx*8]
    mov     eax, r14d
    add     eax, r8d
    movsxd  rax, eax
    mov     [rbp + rax*8], rsi
    inc     r8d
    jmp     .ap
.apd:
    mov     [r13], r12d
    mov     rax, rbp
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits