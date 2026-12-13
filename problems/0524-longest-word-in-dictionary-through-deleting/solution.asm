; LeetCode 524. Longest Word in Dictionary through Deleting
; char *findLongestWord(char *s, char **dictionary, int dictionarySize)

default rel

section .text

; int sub524(char *w, char *s)
sub524:
    xor     ecx, ecx
.loop:
    movsx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .yes
.scan:
    movsx   edx, byte [rsi]
    test    edx, edx
    jz      .no
    inc     rsi
    cmp     edx, eax
    jne     .scan
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

; int cmp524(char *a, char *b) 字典序
cmp524:
.p:
    movsx   eax, byte [rdi]
    movsx   edx, byte [rsi]
    cmp     eax, edx
    jne     .diff
    test    eax, eax
    jz      .same
    inc     rdi
    inc     rsi
    jmp     .p
.diff:
    sub     eax, edx
    ret
.same:
    xor     eax, eax
    ret

; int len524(char *s)
len524:
    xor     eax, eax
.l:
    cmp     byte [rdi + rax], 0
    je      .d
    inc     eax
    jmp     .l
.d:
    ret

global findLongestWord
findLongestWord:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     [rsp], rdi               ; s
    mov     r12, rsi
    mov     r13d, edx
    xor     r14, r14                 ; best 指针
    xor     ebp, ebp                 ; best 长度
    xor     ebx, ebx
.loop:
    cmp     ebx, r13d
    jge     .done
    movsxd  rax, ebx
    mov     r15, [r12 + rax*8]
    mov     rdi, r15
    mov     rsi, [rsp]
    call    sub524
    test    eax, eax
    jz      .next
    mov     rdi, r15
    call    len524
    cmp     eax, ebp
    jl      .next
    jg      .take
    test    r14, r14
    jz      .take
    mov     rdi, r15
    mov     rsi, r14
    call    cmp524
    test    eax, eax
    jge     .next
.take:
    mov     r14, r15
    mov     ebp, eax
    mov     rdi, r15
    call    len524
    mov     ebp, eax
.next:
    inc     ebx
    jmp     .loop
.done:
    mov     rax, r14
    test    rax, rax
    jnz     .ret
    lea     rax, [rel empty524]
.ret:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .data
empty524: db 0