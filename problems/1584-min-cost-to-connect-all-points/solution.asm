; LeetCode 1584. Min Cost to Connect All Points
; int minCostConnectPoints(int** points, int pointsSize, int* pointsColSize)
;
; Prim 最小生成树，曼哈顿距离，O(n^2)。

section .bss
dist84: resd 1005
used84: resb 1005

section .text
global minCostConnectPoints
minCostConnectPoints:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40
    mov     rbp, rsp

    mov     rbx, rdi
    mov     r12d, esi                ; n
    lea     r13, [rel dist84]
    lea     r14, [rel used84]
    ; 初始化
    xor     ecx, ecx
.z:
    cmp     ecx, r12d
    jge     .zd
    movsxd  rax, ecx
    mov     dword [r13 + rax*4], 0x3FFFFFFF
    mov     byte [r14 + rax], 0
    inc     ecx
    jmp     .z
.zd:
    mov     dword [r13], 0
    xor     r15d, r15d               ; 总代价
    xor     r8d, r8d                 ; 已加入点数
.loop:
    ; 找 dist 最小且未使用的点
    mov     ecx, -1
    mov     r9d, 0x3FFFFFFF
    xor     edx, edx
.f:
    cmp     edx, r12d
    jge     .fd
    movsxd  rax, edx
    cmp     byte [r14 + rax], 0
    jne     .fn
    mov     eax, [r13 + rax*4]
    cmp     eax, r9d
    jge     .fn
    mov     r9d, eax
    mov     ecx, edx
.fn:
    inc     edx
    jmp     .f
.fd:
    cmp     ecx, -1
    je      .done
    movsxd  rax, ecx
    mov     byte [r14 + rax], 1
    add     r15d, r9d
    inc     r8d
    cmp     r8d, r12d
    jge     .done
    ; 用新点松弛
    mov     [rbp], ecx
    movsxd  rax, ecx
    mov     r10, [rbx + rax*8]
    mov     r11d, [r10]
    mov     r10d, [r10+4]
    xor     edx, edx
.upd:
    cmp     edx, r12d
    jge     .loop
    movsxd  rax, edx
    cmp     byte [r14 + rax], 0
    jne     .un
    mov     r9, [rbx + rax*8]
    mov     eax, [r9]
    sub     eax, r11d
    mov     ecx, eax
    sar     ecx, 31
    xor     eax, ecx
    sub     eax, ecx                 ; |dx|
    mov     esi, [r9+4]
    sub     esi, r10d
    mov     ecx, esi
    sar     ecx, 31
    xor     esi, ecx
    sub     esi, ecx                 ; |dy|
    add     eax, esi
    movsxd  rcx, edx
    cmp     eax, [r13 + rcx*4]
    jge     .un
    mov     [r13 + rcx*4], eax
.un:
    inc     edx
    jmp     .upd
.done:
    mov     eax, r15d
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
