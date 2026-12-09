; LeetCode 884. Uncommon Words from Two Sentences
; char **uncommonFromSentences(char *s1, char *s2, int *returnSize)
; 把两句话切成词表（指针 + 长度），统计每个词在整个词表中出现的次数，
; 只出现一次的词拷进字符池作为答案。
;
; System V AMD64 ABI: rdi = s1, rsi = s2, rdx = returnSize

default rel

%define MAXW 500

section .bss
align 8
uw_wp:   resq MAXW              ; 词指针
uw_wl:   resd MAXW              ; 词长度
uw_ans:  resq MAXW              ; 答案指针
uw_pool: resb 4000

section .text
global uncommonFromSentences
uncommonFromSentences:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    push    rsi                     ; 暂存 s2
    mov     rsi, rdi                ; 先处理 s1

    mov     r12, rdx                ; returnSize
    xor     r13d, r13d              ; 词数

    lea     rdi, [rel uw_wp]
    lea     rdx, [rel uw_wl]
    call    tokenize                ; 切 s1（rsi 仍为 s1）
    pop     rsi                     ; s2
    lea     rdi, [rel uw_wp]
    lea     rdx, [rel uw_wl]
    call    tokenize

    lea     r14, [rel uw_wp]
    lea     r15, [rel uw_wl]
    lea     rbx, [rel uw_pool]      ; 字符池游标
    xor     r10d, r10d              ; 答案个数
    xor     ebp, ebp                ; i
.outer:
    cmp     ebp, r13d
    jge     .done
    xor     r9d, r9d                ; 出现次数
    xor     r11d, r11d              ; j
.inner:
    cmp     r11d, r13d
    jge     .checked
    movsxd  rax, ebp
    mov     r8d, [r15 + rax*4]      ; 词 i 的长度
    movsxd  rax, r11d
    mov     ecx, [r15 + rax*4]      ; 词 j 的长度
    cmp     r8d, ecx
    jne     .nextj
    movsxd  rax, ebp
    mov     rsi, [r14 + rax*8]
    movsxd  rax, r11d
    mov     rdi, [r14 + rax*8]
    xor     ecx, ecx
.cmp:
    cmp     ecx, r8d
    jge     .same
    movzx   eax, byte [rsi + rcx]
    movzx   edx, byte [rdi + rcx]
    cmp     eax, edx
    jne     .nextj
    inc     ecx
    jmp     .cmp
.same:
    inc     r9d
.nextj:
    inc     r11d
    jmp     .inner
.checked:
    cmp     r9d, 1
    jne     .nexti
    mov     r9, rbx                 ; 记录本词在池中的起点
    movsxd  rax, ebp
    mov     rsi, [r14 + rax*8]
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
    lea     rax, [rel uw_ans]
    movsxd  rdx, r10d
    mov     [rax + rdx*8], r9
    inc     r10d
.nexti:
    inc     ebp
    jmp     .outer
.done:
    mov     [r12], r10d
    lea     rax, [rel uw_ans]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; tokenize：rsi = 字符串，rdi = 词指针数组，rdx = 词长度数组，词数累计在 r13d
tokenize:
    xor     ecx, ecx                ; 词起点
    xor     r8d, r8d                ; 扫描位置
.tchar:
    movzx   eax, byte [rsi + r8]
    test    eax, eax
    jz      .tend
    cmp     eax, ' '
    je      .split
    inc     r8d
    jmp     .tchar
.split:
    movsxd  rax, r13d
    lea     r10, [rsi + rcx]
    mov     [rdi + rax*8], r10
    mov     r10d, r8d
    sub     r10d, ecx
    mov     [rdx + rax*4], r10d
    inc     r13d
    lea     ecx, [r8d + 1]
    inc     r8d
    jmp     .tchar
.tend:
    cmp     r8d, ecx
    jle     .tdone
    movsxd  rax, r13d
    lea     r10, [rsi + rcx]
    mov     [rdi + rax*8], r10
    mov     r10d, r8d
    sub     r10d, ecx
    mov     [rdx + rax*4], r10d
    inc     r13d
.tdone:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits