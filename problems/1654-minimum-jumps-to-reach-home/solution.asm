; LeetCode 1654. Minimum Jumps to Reach Home
; int minimumJumps(int* forbidden, int forbiddenSize, int a, int b, int x)
;
; BFS，状态 = (位置, 上一步是否后退)。

section .bss
blk54:  resb 30005
vis54:  resb 30005*2
q54:    resd 30005*2
hd54:   resd 1
tl54:   resd 1

section .text
global minimumJumps
minimumJumps:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    sub     rsp, 48

    mov     rbx, rdi                 ; forbidden
    mov     r12d, esi                ; n
    mov     r13d, edx                ; a
    mov     r14d, ecx                ; b
    mov     r15d, r8d                ; x

    ; 清空
    lea     r8, [rel blk54]
    lea     r9, [rel vis54]
    xor     ecx, ecx
.z1:
    cmp     ecx, 30005
    jge     .z1d
    movsxd  rax, ecx
    mov     byte [r8 + rax], 0
    mov     byte [r9 + rax], 0
    inc     ecx
    jmp     .z1
.z1d:
    ; 上界 lim = max(x, 2000)，再取 forbidden 最大值，最后加 a+b
    mov     ebp, r15d
    cmp     ebp, 2000
    jge     .lb
    mov     ebp, 2000
.lb:
    xor     ecx, ecx
.mf:
    cmp     ecx, r12d
    jge     .mfd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, ebp
    jle     .mfn
    mov     ebp, eax
.mfn:
    inc     ecx
    jmp     .mf
.mfd:
    add     ebp, r13d
    add     ebp, r14d
    cmp     ebp, 29000
    jle     .lc
    mov     ebp, 29000
.lc:
    ; 标记禁区
    xor     ecx, ecx
.mk:
    cmp     ecx, r12d
    jge     .mkd
    movsxd  rax, ecx
    mov     eax, [rbx + rax*4]
    cmp     eax, ebp
    jg      .mkn
    cdqe
    mov     byte [r8 + rax], 1
.mkn:
    inc     ecx
    jmp     .mk
.mkd:
    test    r15d, r15d
    jz      .zero
    cmp     byte [r8], 1
    je      .no
    ; 基址
    lea     r10, [rel q54]
    mov     byte [rel vis54], 1      ; 状态 0（pos=0, dir=0）
    mov     dword [rel hd54], 0
    mov     dword [rel tl54], 1
    mov     dword [r10], 0
    mov     dword [rsp], 0           ; 当前距离
    mov     dword [rsp+8], 1         ; 本层结束的队尾
.bfs:
    mov     eax, [rel hd54]
    cmp     eax, [rel tl54]
    jge     .no
    cmp     eax, [rsp+8]
    jne     .go
    mov     eax, [rel tl54]
    mov     [rsp+8], eax
    inc     dword [rsp]
.go:
    mov     eax, [rel hd54]
    cdqe
    mov     eax, [r10 + rax*4]
    inc     dword [rel hd54]
    mov     edx, eax
    and     edx, 1                   ; dir
    shr     eax, 1                   ; pos
    mov     [rsp+16], eax
    mov     [rsp+24], edx

    ; 向前跳 a
    mov     ecx, eax
    add     ecx, r13d
    cmp     ecx, ebp
    jg      .back
    movsxd  rax, ecx
    cmp     byte [r8 + rax], 1
    je      .back
    cmp     byte [r9 + rax*2], 1
    je      .back
    cmp     ecx, r15d
    je      .found
    mov     byte [r9 + rax*2], 1
    mov     eax, ecx
    add     eax, eax
    mov     edx, [rel tl54]
    movsxd  rdx, edx
    mov     [r10 + rdx*4], eax
    inc     dword [rel tl54]
.back:
    cmp     dword [rsp+24], 0
    jne     .next
    mov     eax, [rsp+16]
    sub     eax, r14d
    js      .next
    movsxd  rax, eax
    cmp     byte [r8 + rax], 1
    je      .next
    cmp     byte [r9 + rax*2 + 1], 1
    je      .next
    cmp     eax, r15d
    je      .found
    mov     byte [r9 + rax*2 + 1], 1
    add     eax, eax
    inc     eax
    mov     edx, [rel tl54]
    movsxd  rdx, edx
    mov     [r10 + rdx*4], eax
    inc     dword [rel tl54]
.next:
    jmp     .bfs
.found:
    mov     eax, [rsp]
    inc     eax
    jmp     .ret
.zero:
    xor     eax, eax
    jmp     .ret
.no:
    mov     eax, -1
.ret:
    add     rsp, 48
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
