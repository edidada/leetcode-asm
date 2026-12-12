; LeetCode 1466. Reorder Routes to Make All Paths Lead to the City Zero
; int minReorder(int n, int** connections, int connectionsSize, int* connectionsColSize)
;
; 建双向邻接表并标记每条弧是否为原始方向，从 0 出发 BFS，
; 凡是"从父节点指向子节点"的原始弧都需要反向。

section .bss
head66: resd 50005
to66:   resd 100005
nxt66:  resd 100005
flg66:  resd 100005
q66:    resd 50005
vis66:  resb 50005

section .text
global minReorder
minReorder:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     [rsp], edi               ; n
    mov     [rsp+8], rsi             ; connections
    mov     [rsp+16], edx            ; connectionsSize

    lea     rbx, [rel head66]
    lea     r12, [rel to66]
    lea     r13, [rel nxt66]
    lea     r14, [rel flg66]

    xor     ecx, ecx
.ih:
    cmp     ecx, edi
    jge     .ihd
    movsxd  rax, ecx
    mov     dword [rbx + rax*4], -1
    inc     ecx
    jmp     .ih
.ihd:
    xor     ecx, ecx
.ec:
    cmp     ecx, [rsp+16]
    jge     .ecd
    mov     rsi, [rsp+8]
    movsxd  rax, ecx
    mov     rsi, [rsi + rax*8]
    mov     eax, [rsi]               ; u
    mov     edx, [rsi+4]             ; v
    mov     r8d, ecx
    add     r8d, r8d                 ; 2i
    ; 弧 u -> v（原始方向）
    movsxd  r9, r8d
    mov     [r12 + r9*4], edx
    mov     dword [r14 + r9*4], 1
    movsxd  rax, eax
    mov     r10d, [rbx + rax*4]
    mov     [r13 + r9*4], r10d
    mov     [rbx + rax*4], r8d
    ; 弧 v -> u（反向）
    inc     r8d
    movsxd  r9, r8d
    mov     eax, [rsi]
    mov     [r12 + r9*4], eax
    mov     dword [r14 + r9*4], 0
    movsxd  rdx, edx
    mov     r10d, [rbx + rdx*4]
    mov     [r13 + r9*4], r10d
    mov     [rbx + rdx*4], r8d
    inc     ecx
    jmp     .ec
.ecd:
    lea     r15, [rel q66]
    lea     rdi, [rel vis66]
    xor     eax, eax
    mov     ecx, [rsp]               ; n
.zv:
    test    ecx, ecx
    js      .zvd
    movsxd  rdx, ecx
    mov     byte [rdi + rdx], 0
    dec     ecx
    jmp     .zv
.zvd:
    mov     byte [rdi], 1
    mov     dword [r15], 0
    mov     dword [rsp+24], 1        ; qtail
    mov     dword [rsp+28], 0        ; qhead
    mov     dword [rsp+32], 0        ; ans
.bf:
    mov     eax, [rsp+28]
    cmp     eax, [rsp+24]
    jge     .bfd
    movsxd  rax, eax
    mov     r8d, [r15 + rax*4]       ; u
    inc     dword [rsp+28]
    movsxd  rax, r8d
    mov     r9d, [rbx + rax*4]       ; e
.el:
    cmp     r9d, -1
    je      .bf
    movsxd  rax, r9d
    mov     r10d, [r12 + rax*4]      ; v
    movsxd  rdx, r10d
    cmp     byte [rdi + rdx], 0
    jne     .en
    mov     byte [rdi + rdx], 1
    mov     eax, [r14 + rax*4]
    add     [rsp+32], eax
    mov     eax, [rsp+24]
    movsxd  rcx, eax
    mov     [r15 + rcx*4], r10d
    inc     dword [rsp+24]
.en:
    movsxd  rax, r9d
    mov     r9d, [r13 + rax*4]
    jmp     .el
.bfd:
    mov     eax, [rsp+32]
    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
