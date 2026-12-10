; LeetCode 756. Pyramid Transition Matrix
; bool pyramidTransition(char *bottom, char **allowed, int allowedSize)
;
; 把 26x26 的字母对映射成一个 32 位掩码（bit c 表示 允许 (a,b)->c）。
; 行与行之间 DFS：从下一行位置 0 开始，枚举所有合法顶块，铺满后递归处理再上一层。

default rel
%define MAXL 12

section .bss
align 4
g_map:  resd 26*26
g_rows: resb MAXL*MAXL

section .text
global pyramidTransition
pyramidTransition:
    push    rbx
    push    rbp
    push    r12
    push    r13

    mov     r12, rdi                ; bottom
    mov     r13, rsi                ; allowed
    mov     ebp, edx                ; allowedSize

    lea     rdi, [rel g_map]
    xor     eax, eax
    mov     ecx, 26*26
    rep     stosd

    xor     ebx, ebx
.build:
    cmp     ebx, ebp
    jge     .copy
    movsxd  rax, ebx
    mov     rsi, [r13 + rax*8]
    movzx   eax, byte [rsi]
    sub     eax, 'A'
    imul    eax, 26
    movzx   ecx, byte [rsi + 1]
    sub     ecx, 'A'
    add     eax, ecx
    movzx   edx, byte [rsi + 2]
    sub     edx, 'A'
    mov     ecx, edx
    mov     edx, 1
    shl     edx, cl
    lea     rsi, [rel g_map]
    movsxd  rax, eax
    or      [rsi + rax*4], edx
    inc     ebx
    jmp     .build

.copy:
    lea     rsi, [rel g_rows]
    xor     ecx, ecx
.clen:
    mov     al, [r12 + rcx]
    test    al, al
    jz      .len_done
    sub     al, 'A'
    mov     [rsi + rcx], al
    inc     ecx
    jmp     .clen
.len_done:
    xor     edi, edi                ; depth 0
    mov     esi, ecx                ; len
    call    can

    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; can(depth=edi, len=esi) -> eax
can:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edi
    mov     r13d, esi
    cmp     r13d, 1
    jle     .ctrue
    mov     edi, r12d
    mov     esi, r13d
    xor     edx, edx
    call    gen
    jmp     .cout
.ctrue:
    mov     eax, 1
.cout:
    pop     r13
    pop     r12
    pop     rbx
    ret

; gen(depth=edi, len=esi, pos=edx) -> eax
gen:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx

    lea     rbx, [rel g_rows]
    mov     eax, r12d
    imul    eax, MAXL
    add     rbx, rax
    movsxd  rax, r14d
    movzx   ecx, byte [rbx + rax]
    imul    ecx, 26
    movzx   edx, byte [rbx + rax + 1]
    add     ecx, edx
    lea     rdx, [rel g_map]
    movsxd  rcx, ecx
    mov     r15d, [rdx + rcx*4]

    xor     ebp, ebp
.gloop:
    cmp     ebp, 26
    jge     .gfalse
    mov     ecx, ebp
    mov     eax, 1
    shl     eax, cl
    test    r15d, eax
    jz      .gnext
    mov     eax, r12d
    inc     eax
    imul    eax, MAXL
    lea     rdx, [rel g_rows]
    add     rdx, rax
    movsxd  rax, r14d
    mov     [rdx + rax], bpl
    mov     eax, r13d
    sub     eax, 2
    cmp     r14d, eax
    jne     .grec
    lea     edi, [r12d + 1]
    lea     esi, [r13d - 1]
    call    can
    test    eax, eax
    jnz     .gtrue
    jmp     .gnext
.grec:
    mov     edi, r12d
    mov     esi, r13d
    lea     edx, [r14d + 1]
    call    gen
    test    eax, eax
    jnz     .gtrue
.gnext:
    inc     ebp
    jmp     .gloop
.gtrue:
    mov     eax, 1
    jmp     .gout
.gfalse:
    xor     eax, eax
.gout:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits