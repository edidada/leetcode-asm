; LeetCode 1268. Search Suggestions System
; char*** suggestedProducts(char** products, int productsSize, char* searchWord,
;                           int* returnSize, int** returnColumnSizes)
;
; 商品按字典序排序；对每个前缀二分出第一个不小于该前缀的位置，
; 再往后取最多 3 个满足前缀的字符串。

extern qsort
extern malloc

section .text

; int str_cmp(const void* a, const void* b)
str_cmp:
    push    rbx
    mov     rbx, [rdi]
    mov     rdx, [rsi]
.l:
    movzx   eax, byte [rbx]
    movzx   ecx, byte [rdx]
    cmp     eax, ecx
    jne     .d
    test    eax, eax
    jz      .d
    inc     rbx
    inc     rdx
    jmp     .l
.d:
    sub     eax, ecx
    pop     rbx
    ret

; int cmp_pre(char* s /*rdi*/, char* pre /*rsi*/, int len /*edx*/)
cmp_pre:
    xor     ecx, ecx
.l:
    cmp     ecx, edx
    jge     .eq
    movzx   eax, byte [rdi + rcx]
    movzx   r11d, byte [rsi + rcx]
    cmp     eax, r11d
    jne     .d
    test    eax, eax
    jz      .eq
    inc     ecx
    jmp     .l
.eq:
    xor     eax, eax
    ret
.d:
    sub     eax, r11d
    ret

global suggestedProducts
suggestedProducts:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi                  ; products
    mov     r12d, esi                 ; n
    mov     r13, rdx                  ; searchWord
    mov     r14, rcx                  ; returnSize
    mov     r15, r8                   ; returnColumnSizes

    xor     ebp, ebp
.slf:
    cmp     byte [r13 + rbp], 0
    je      .sld
    inc     ebp
    jmp     .slf
.sld:
    mov     [rsp+36], ebp             ; rows

    movsxd  rdi, r12d
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     [rsp], rax                ; sorted

    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .go
    mov     rax, [rbx + rcx*8]
    mov     rdx, [rsp]
    mov     [rdx + rcx*8], rax
    inc     ecx
    jmp     .cp
.go:
    mov     rdi, [rsp]
    movsxd  rsi, r12d
    mov     edx, 8
    lea     rcx, [rel str_cmp]
    call    qsort wrt ..plt

    movsxd  rdi, ebp
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     [rsp+8], rax              ; data

    movsxd  rdi, ebp
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rsp+16], rax             ; rcs
    mov     [r14], ebp
    mov     [r15], rax

    mov     dword [rsp+24], 1         ; len
.ll:
    mov     eax, [rsp+24]
    cmp     eax, [rsp+36]
    jg      .fini

    mov     edi, 24
    call    malloc wrt ..plt
    mov     ecx, [rsp+24]
    dec     ecx
    movsxd  rcx, ecx
    mov     rdx, [rsp+8]
    mov     [rdx + rcx*8], rax

    xor     r8d, r8d
    mov     r9d, r12d
.lb:
    cmp     r8d, r9d
    jge     .lbd
    lea     r10d, [r8d + r9d]
    sar     r10d, 1
    movsxd  rcx, r10d
    mov     rdi, [rsp]
    mov     rdi, [rdi + rcx*8]
    mov     rsi, r13
    mov     edx, [rsp+24]
    call    cmp_pre
    test    eax, eax
    jl      .lbup
    mov     r9d, r10d
    jmp     .lb
.lbup:
    lea     r8d, [r10d + 1]
    jmp     .lb
.lbd:
    mov     [rsp+28], r8d
    mov     dword [rsp+32], 0
.coll:
    mov     eax, [rsp+32]
    cmp     eax, 3
    jge     .colld
    mov     eax, [rsp+28]
    cmp     eax, r12d
    jge     .colld
    movsxd  rcx, eax
    mov     rdi, [rsp]
    mov     rdi, [rdi + rcx*8]
    mov     rsi, r13
    mov     edx, [rsp+24]
    call    cmp_pre
    test    eax, eax
    jne     .colld

    mov     eax, [rsp+28]
    movsxd  rcx, eax
    mov     rax, [rsp]
    mov     rdi, [rax + rcx*8]        ; s
    mov     eax, [rsp+24]
    dec     eax
    movsxd  rax, eax
    mov     rdx, [rsp+8]
    mov     rdx, [rdx + rax*8]        ; 该行数组
    movsxd  rcx, dword [rsp+32]
    mov     [rdx + rcx*8], rdi
    inc     dword [rsp+32]
    inc     dword [rsp+28]
    jmp     .coll
.colld:
    mov     eax, [rsp+24]
    dec     eax
    movsxd  rcx, eax
    mov     rdx, [rsp+16]
    mov     eax, [rsp+32]
    mov     [rdx + rcx*4], eax
    inc     dword [rsp+24]
    jmp     .ll
.fini:
    mov     rax, [rsp+8]
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits