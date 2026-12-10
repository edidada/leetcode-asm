; LeetCode 797. All Paths From Source to Target
; int** allPathsSourceTarget(int** graph, int graphSize, int* graphColSize,
;                            int* returnSize, int** returnColumnSizes)
;
; 递归 DFS：path 保存当前路径，到达 n-1 就复制一份。

extern malloc
extern memcpy

%define MAXN 16
%define MAXP 4096

section .bss
align 4
path:   resd MAXN
g_n:    resd 1
g_bn:   resd 1
g_graph: resq 1
g_cs:    resq 1
g_res:   resq 1
g_resc:  resq 1

section .text
global allPathsSourceTarget
allPathsSourceTarget:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     [rel g_graph], rdi
    mov     [rel g_cs], rdx
    mov     [rel g_n], esi
    mov     r14, rcx
    mov     r15, r8

    mov     edi, MAXP
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     [rel g_res], rax

    mov     edi, MAXP
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     [rel g_resc], rax

    mov     dword [rel path], 0
    mov     dword [rel g_bn], 0

    xor     edi, edi
    mov     esi, 1
    call    dfs

    mov     eax, [rel g_bn]
    mov     [r14], eax
    mov     rdi, [rel g_resc]
    mov     [r15], rdi
    mov     rax, [rel g_res]

    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; dfs(node = edi, len = esi)
dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi
    mov     r13d, esi
    mov     eax, [rel g_n]
    dec     eax
    cmp     r12d, eax
    jne     .expand

    ; 到终点：保存路径
    mov     eax, [rel g_bn]
    movsxd  rcx, eax
    mov     rdi, [rel g_resc]
    mov     [rdi + rcx*4], r13d
    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rdx, rax
    mov     ecx, [rel g_bn]
    movsxd  rcx, ecx
    mov     rsi, [rel g_res]
    mov     [rsi + rcx*8], rdx
    mov     r8, rdx
    lea     rsi, [rel path]
    mov     rdi, r8
    movsxd  rdx, r13d
    shl     rdx, 2
    call    memcpy wrt ..plt
    inc     dword [rel g_bn]
    jmp     .done

.expand:
    mov     rax, [rel g_graph]
    movsxd  rcx, r12d
    mov     rbx, [rax + rcx*8]
    mov     rax, [rel g_cs]
    movsxd  rcx, r12d
    mov     r15d, [rax + rcx*4]
    xor     r14d, r14d
.nl:
    cmp     r14d, r15d
    jge     .nl_done
    movsxd  rax, r14d
    mov     eax, [rbx + rax*4]
    lea     rdx, [rel path]
    movsxd  rcx, r13d
    mov     [rdx + rcx*4], eax
    mov     edi, eax
    lea     esi, [r13d + 1]
    call    dfs
    inc     r14d
    jmp     .nl
.nl_done:
.done:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits