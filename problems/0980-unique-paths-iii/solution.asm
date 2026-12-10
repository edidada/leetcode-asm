; LeetCode 980. Unique Paths III
; int uniquePathsIII(int** grid, int gridSize, int* gridColSize)
;
; 回溯 DFS：从起点出发，经过每个空格一次，最后到达终点。
; 进入空格前临时标成 3（已访问），返回时还原；到达终点且剩余待访问格数为 0 时计数。

section .bss
align 8
gp:    resq 1
grows: resd 1
gcols: resd 1

section .text
global uniquePathsIII
uniquePathsIII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     [rel gp], rdi
    mov     dword [rel grows], esi
    mov     eax, [rdx]
    mov     dword [rel gcols], eax

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, eax          ; cols

    xor     r14d, r14d         ; 非障碍格数
    mov     r15d, -1           ; 起点行
    xor     ebp, ebp           ; 起点列
    xor     r8d, r8d           ; r
.row:
    cmp     r8d, r12d
    jge     .rowd
    movsxd  rax, r8d
    mov     rsi, [rbx + rax*8]
    xor     r9d, r9d           ; c
.col:
    cmp     r9d, r13d
    jge     .cold
    movsxd  rax, r9d
    mov     edx, [rsi + rax*4]
    cmp     edx, -1
    je      .cn
    inc     r14d
    cmp     edx, 1
    jne     .cn
    mov     r15d, r8d
    mov     ebp, r9d
.cn:
    inc     r9d
    jmp     .col
.cold:
    inc     r8d
    jmp     .row
.rowd:
    mov     edi, r15d
    mov     esi, ebp
    mov     edx, r14d
    dec     edx
    call    solve
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; solve(edi=r, esi=c, edx=remain) -> eax 路径数
; 栈帧：[rsp]=计数 [rsp+4]=方向 [rsp+8]=nr [rsp+12]=nc [rsp+16]=行指针
solve:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     ebx, edi           ; r
    mov     ebp, esi           ; c
    mov     r12d, edx          ; remain
    mov     r13, [rel gp]
    mov     r14d, [rel gcols]

    ; 当前格
    movsxd  rdx, ebx
    mov     rdx, [r13 + rdx*8]
    movsxd  rcx, ebp
    cmp     dword [rdx + rcx*4], 2
    jne     .go
    xor     eax, eax
    test    r12d, r12d
    jnz     .out
    mov     eax, 1
    jmp     .out

.go:
    mov     dword [rsp], 0
    mov     dword [rsp + 4], 0
.dir:
    mov     ecx, [rsp + 4]
    cmp     ecx, 4
    jge     .end
    mov     eax, ebx
    mov     r8d, ebp
    cmp     ecx, 0
    jne     .d1
    dec     eax
    jmp     .chk
.d1:
    cmp     ecx, 1
    jne     .d2
    inc     eax
    jmp     .chk
.d2:
    cmp     ecx, 2
    jne     .d3
    dec     r8d
    jmp     .chk
.d3:
    inc     r8d
.chk:
    test    eax, eax
    js      .dn
    mov     edx, [rel grows]
    cmp     eax, edx
    jge     .dn
    test    r8d, r8d
    js      .dn
    cmp     r8d, r14d
    jge     .dn
    mov     [rsp + 8], eax
    mov     [rsp + 12], r8d
    movsxd  rdx, eax
    mov     rdx, [r13 + rdx*8]
    mov     [rsp + 16], rdx
    movsxd  rcx, r8d
    mov     ecx, [rdx + rcx*4]
    cmp     ecx, 0
    jne     .isend
    ; 空格：标 3、递归、还原
    movsxd  rcx, r8d
    mov     dword [rdx + rcx*4], 3
    mov     edi, eax
    mov     esi, r8d
    mov     edx, r12d
    dec     edx
    call    solve
    mov     ecx, [rsp]
    add     ecx, eax
    mov     [rsp], ecx
    mov     rdx, [rsp + 16]
    movsxd  rcx, dword [rsp + 12]
    mov     dword [rdx + rcx*4], 0
    jmp     .dn
.isend:
    cmp     ecx, 2
    jne     .dn
    mov     edi, dword [rsp + 8]
    mov     esi, dword [rsp + 12]
    mov     edx, r12d
    dec     edx
    call    solve
    mov     ecx, [rsp]
    add     ecx, eax
    mov     [rsp], ecx
.dn:
    mov     ecx, [rsp + 4]
    inc     ecx
    mov     [rsp + 4], ecx
    jmp     .dir
.end:
    mov     eax, [rsp]
.out:
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits