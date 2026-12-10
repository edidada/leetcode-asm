; LeetCode 1345. Jump Game IV
; int minJumps(int* arr, int arrSize)
;
; BFS：从 0 出发，可以到 i-1、i+1，或任意值相同的位置。
; 用开放寻址哈希把相同值串成链表，每个链表只展开一次，保证线性。

section .bss
align 16
hval45:  resd 131072
hhead45: resd 131072
huse45:  resd 131072
exp45:   resd 131072
gid45:   resd 50000
next45:  resd 50000
dist45:  resd 50000
q45:     resd 50000

section .text
global minJumps
minJumps:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     rbx, rdi
    mov     r12d, esi
    cmp     r12d, 1
    jg      .go
    xor     eax, eax
    jmp     .ret
.go:
    lea     rdi, [rel huse45]
    mov     ecx, 131072
    xor     eax, eax
    rep stosd
    lea     rdi, [rel exp45]
    mov     ecx, 131072
    xor     eax, eax
    rep stosd

    ; 分组：开放寻址哈希
    xor     r13d, r13d                ; i
.b:
    cmp     r13d, r12d
    jge     .bd
    mov     r8d, [rbx + r13*4]        ; v
    mov     eax, r8d
    mov     ecx, 0x9E3779B1
    imul    eax, ecx
    shr     eax, 17
    and     eax, 131071
    lea     rdi, [rel huse45]
    lea     rsi, [rel hval45]
.pb:
    cmp     dword [rdi + rax*4], 0
    je      .new
    cmp     [rsi + rax*4], r8d
    je      .found
    inc     eax
    and     eax, 131071
    jmp     .pb
.new:
    mov     dword [rdi + rax*4], 1
    mov     [rsi + rax*4], r8d
    lea     rdi, [rel hhead45]
    mov     dword [rdi + rax*4], -1
.found:
    lea     rdi, [rel hhead45]
    mov     ecx, [rdi + rax*4]
    lea     rsi, [rel next45]
    mov     [rsi + r13*4], ecx
    mov     [rdi + rax*4], r13d
    lea     rsi, [rel gid45]
    mov     [rsi + r13*4], eax
    inc     r13d
    jmp     .b

.bd:
    lea     rdi, [rel dist45]
    mov     ecx, 50000
    mov     eax, -1
    rep stosd

    lea     r8, [rel dist45]
    lea     r9, [rel q45]
    mov     dword [r8], 0
    mov     dword [r9], 0
    xor     r10d, r10d                ; head
    mov     r11d, 1                   ; tail
    lea     r13, [rel gid45]
    lea     r14, [rel next45]
.bfs:
    cmp     r10d, r11d
    jge     .done
    movsxd  rax, dword [r9 + r10*4]
    inc     r10d
    mov     ecx, [r8 + rax*4]
    mov     edx, r12d
    dec     edx
    cmp     eax, edx
    je      .done
    ; i-1
    mov     edx, eax
    dec     edx
    js      .n1
    movsxd  rdi, edx
    cmp     dword [r8 + rdi*4], -1
    jne     .n1
    lea     esi, [ecx + 1]
    mov     [r8 + rdi*4], esi
    mov     [r9 + r11*4], edx
    inc     r11d
.n1:
    lea     edx, [eax + 1]
    cmp     edx, r12d
    jge     .grp
    movsxd  rdi, edx
    cmp     dword [r8 + rdi*4], -1
    jne     .grp
    lea     esi, [ecx + 1]
    mov     [r8 + rdi*4], esi
    mov     [r9 + r11*4], edx
    inc     r11d
.grp:
    movsxd  rdx, eax
    mov     edi, [r13 + rdx*4]        ; 组槽位
    lea     rsi, [rel exp45]
    cmp     dword [rsi + rdi*4], 0
    jne     .bfs
    mov     dword [rsi + rdi*4], 1
    movsxd  rdi, edi
    lea     rsi, [rel hhead45]
    mov     ebx, [rsi + rdi*4]        ; p
.gi:
    cmp     ebx, -1
    je      .bfs
    movsxd  rdi, ebx
    cmp     dword [r8 + rdi*4], -1
    jne     .gin
    lea     esi, [ecx + 1]
    mov     [r8 + rdi*4], esi
    mov     [r9 + r11*4], ebx
    inc     r11d
.gin:
    mov     ebx, [r14 + rdi*4]
    jmp     .gi

.done:
    lea     r8, [rel dist45]
    mov     edx, r12d
    dec     edx
    movsxd  rdx, edx
    mov     eax, [r8 + rdx*4]
.ret:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits