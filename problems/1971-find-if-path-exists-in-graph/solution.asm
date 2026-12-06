; LeetCode 1971. Find if Path Exists in Graph
; bool validPath(int n, int **edges, int edgesSize, int *edgesColSize,
;                int source, int destination)
; 并查集：把每条边的两个端点合并，最后判断 source 与 destination 是否同属一个集合。
; 使用路径减半（path halving）压缩路径。
;
; System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, r8d = source, r9d = destination

default rel

section .bss
align 4
uf_parent:
    resd 200005

section .text
global validPath
validPath:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, r8d               ; source
    mov     r13d, r9d               ; destination
    mov     r15d, edx               ; edgesSize
    lea     r11, [rel uf_parent]

    xor     eax, eax                ; 初始化 parent[i] = i
.init:
    cmp     eax, edi
    jge     .init_done
    mov     dword [r11 + rax*4], eax
    inc     eax
    jmp     .init
.init_done:
    xor     r10d, r10d              ; 边下标

.edge:
    cmp     r10d, r15d
    jge     .query
    mov     rcx, [rsi + r10*8]      ; 边 [u, v]
    mov     eax, dword [rcx]        ; u
    mov     ebx, dword [rcx + 4]    ; v
    call    .find
    mov     r14d, eax               ; root(u)
    mov     eax, ebx
    call    .find
    cmp     r14d, eax
    je      .next_edge
    mov     dword [r11 + r14*4], eax ; parent[root(u)] = root(v)
.next_edge:
    inc     r10d
    jmp     .edge

.query:
    mov     eax, r12d
    call    .find
    mov     r14d, eax
    mov     eax, r13d
    call    .find
    cmp     r14d, eax
    sete    al
    movzx   eax, al
    jmp     .ret

; 查找 x 所在集合的根；入参 eax，返回 eax
.find:
    mov     ecx, dword [r11 + rax*4]
    cmp     ecx, eax
    je      .find_ret
    mov     edx, dword [r11 + rcx*4]
    mov     dword [r11 + rax*4], edx ; 路径减半
    mov     eax, edx
    jmp     .find
.find_ret:
    ret

.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
