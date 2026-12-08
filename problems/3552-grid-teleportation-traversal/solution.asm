; LeetCode 3552. Grid Teleportation Traversal
; int minMoves(char **grid, int gridSize, int *gridColSize)
; 0-1 BFS：四方向移动代价 1，同字母传送代价 0。每个字母只使用一次。
; 传送门位置用 26 个链表预处理；双端队列用环形数组实现。
;
; System V AMD64 ABI:
;   rdi = grid, esi = gridSize, rdx = gridColSize

default rel

section .rodata
mt_dr:
    db -1, 1, 0, 0
mt_dc:
    db 0, 0, -1, 1

section .bss
align 4
mt_dist:
    resd 1000000
mt_next:
    resd 1000000
mt_dq:
    resd 4194304
mt_phead:
    resd 26
align 1
mt_used:
    resb 26

section .text
global minMoves
minMoves:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                ; grid
    mov     r13d, esi               ; m
    mov     r14d, [rdx]             ; n
    mov     eax, r13d
    imul    eax, r14d
    mov     r15d, eax               ; V
    lea     rbx, [rel mt_dist]
    lea     rbp, [rel mt_dq]

    ; dist 初始化为无穷大
    xor     ecx, ecx
.cd:
    cmp     ecx, r15d
    jge     .cd_done
    mov     dword [rbx + rcx*4], 0x3f3f3f3f
    inc     ecx
    jmp     .cd
.cd_done:

    ; 传送链表头与使用标记
    lea     r8, [rel mt_phead]
    lea     r9, [rel mt_used]
    xor     ecx, ecx
.ci:
    cmp     ecx, 26
    jge     .ci_done
    mov     dword [r8 + rcx*4], -1
    mov     byte [r9 + rcx], 0
    inc     ecx
    jmp     .ci
.ci_done:

    ; 构建每个字母的位置链表
    xor     r8d, r8d                ; r
.brow:
    cmp     r8d, r13d
    jge     .bdone
    movsxd  rax, r8d
    mov     r10, [r12 + rax*8]
    mov     r11d, r8d
    imul    r11d, r14d              ; r * n
    xor     r9d, r9d                ; c
.bcol:
    cmp     r9d, r14d
    jge     .bnext
    movsxd  rax, r9d
    movzx   edx, byte [r10 + rax]
    cmp     edx, 'A'
    jb      .bskip
    cmp     edx, 'Z'
    ja      .bskip
    sub     edx, 'A'
    lea     eax, [r11d + r9d]       ; flat index
    movsxd  rax, eax
    lea     rcx, [rel mt_next]
    lea     rdi, [rel mt_phead]
    mov     esi, [rdi + rdx*4]
    mov     [rcx + rax*4], esi
    mov     [rdi + rdx*4], eax
.bskip:
    inc     r9d
    jmp     .bcol
.bnext:
    inc     r8d
    jmp     .brow
.bdone:

    ; 0-1 BFS
    mov     dword [rbx], 0
    mov     dword [rsp], 0          ; head
    mov     dword [rsp + 8], 1      ; tail
    mov     dword [rbp], 0

.bfs:
    mov     eax, [rsp]
    cmp     eax, [rsp + 8]
    je      .not_found
    mov     ecx, eax
    and     ecx, 0x3fffff
    mov     r10d, [rbp + rcx*4]     ; 当前格
    inc     eax
    mov     [rsp], eax

    movsxd  rcx, r10d
    mov     r11d, [rbx + rcx*4]     ; d
    mov     eax, r10d
    xor     edx, edx
    div     r14d                    ; eax = i, edx = j
    mov     r8d, eax
    mov     r9d, edx

    ; 到达终点
    lea     eax, [r13d - 1]
    cmp     r8d, eax
    jne     .not_goal
    lea     eax, [r14d - 1]
    cmp     r9d, eax
    jne     .not_goal
    mov     eax, r11d
    jmp     .ret
.not_goal:

    ; 传送门
    movsxd  rax, r8d
    mov     rsi, [r12 + rax*8]
    movsxd  rax, r9d
    movzx   edx, byte [rsi + rax]
    cmp     edx, 'A'
    jb      .noportal
    cmp     edx, 'Z'
    ja      .noportal
    sub     edx, 'A'
    lea     rax, [rel mt_used]
    cmp     byte [rax + rdx], 0
    jne     .noportal
    mov     byte [rax + rdx], 1
    lea     rcx, [rel mt_phead]
    mov     eax, [rcx + rdx*4]      ; p = 链表头
    lea     rdi, [rel mt_next]

.portal_loop:
    cmp     eax, -1
    je      .noportal
    movsxd  rcx, eax
    cmp     dword [rbx + rcx*4], r11d
    jle     .portal_next
    mov     [rbx + rcx*4], r11d
    mov     ecx, [rsp]
    dec     ecx
    mov     [rsp], ecx
    and     ecx, 0x3fffff
    mov     [rbp + rcx*4], eax
.portal_next:
    movsxd  rcx, eax
    mov     eax, [rdi + rcx*4]
    jmp     .portal_loop

.noportal:
    xor     edx, edx                ; 方向下标
.nb:
    cmp     edx, 4
    jge     .bfs
    lea     rax, [rel mt_dr]
    movsx   ecx, byte [rax + rdx]
    add     ecx, r8d                ; ni
    lea     rax, [rel mt_dc]
    movsx   esi, byte [rax + rdx]
    add     esi, r9d                ; nj
    cmp     ecx, 0
    jl      .nbnext
    cmp     ecx, r13d
    jge     .nbnext
    cmp     esi, 0
    jl      .nbnext
    cmp     esi, r14d
    jge     .nbnext
    mov     eax, ecx
    imul    eax, r14d
    add     eax, esi
    mov     edi, eax                ; 新格子编号
    movsxd  rax, ecx
    mov     rax, [r12 + rax*8]
    movsxd  rcx, esi
    cmp     byte [rax + rcx], '#'
    je      .nbnext
    movsxd  rcx, edi
    lea     eax, [r11d + 1]
    cmp     eax, [rbx + rcx*4]
    jge     .nbnext
    mov     [rbx + rcx*4], eax
    mov     ecx, [rsp + 8]
    mov     esi, ecx
    and     esi, 0x3fffff
    mov     [rbp + rsi*4], edi
    inc     ecx
    mov     [rsp + 8], ecx
.nbnext:
    inc     edx
    jmp     .nb

.not_found:
    mov     eax, -1
.ret:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
