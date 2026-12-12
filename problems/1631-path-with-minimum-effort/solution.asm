; LeetCode 1631. Path With Minimum Effort
; int minimumEffortPath(int** heights, int heightsSize, int* heightsColSize)
;
; 二分答案 D + BFS 连通性判定。

section .bss
vis31:  resb 100*100
que31:  resd 100*100
head31: resd 1
tail31: resd 1

section .text
global minimumEffortPath
minimumEffortPath:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    sub     rsp, 48

    mov     rbx, rdi                 ; heights
    mov     r12d, esi                ; rows
    mov     eax, [rdx]               ; cols
    mov     r13d, eax
    xor     r14d, r14d               ; lo
    mov     r15d, 1000000            ; hi
.bin:
    cmp     r14d, r15d
    jge     .bind
    mov     eax, r14d
    add     eax, r15d
    shr     eax, 1                   ; mid
    mov     [rsp], eax
    mov     edi, eax
    call    reach31
    test    eax, eax
    jz      .fail
    mov     eax, [rsp]
    mov     r15d, eax                ; hi = mid
    jmp     .bin
.fail:
    mov     eax, [rsp]
    lea     r14d, [rax + 1]          ; lo = mid + 1
    jmp     .bin
.bind:
    mov     eax, r14d
    add     rsp, 48
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; edi = 阈值；返回 1 表示可达。需要 rbx=heights, r12d=rows, r13d=cols
reach31:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     r14d, edi                ; 阈值
    ; 清空 vis
    mov     eax, r12d
    imul    eax, r13d
    mov     r15d, eax
    xor     ecx, ecx
.clr:
    cmp     ecx, r15d
    jge     .clrd
    movsxd  rdx, ecx
    lea     r8, [rel vis31]
    mov     byte [r8 + rdx], 0
    inc     ecx
    jmp     .clr
.clrd:
    mov     byte [rel vis31], 1
    mov     dword [rel head31], 0
    mov     dword [rel tail31], 1
    mov     dword [rel que31], 0
    ; 结束条件检查：1x1
    cmp     r15d, 1
    jle     .yes
.bfs:
    mov     eax, [rel head31]
    cmp     eax, [rel tail31]
    jge     .no
    cdqe
    lea     r8, [rel que31]
    mov     eax, [r8 + rax*4]
    inc     dword [rel head31]
    ; 当前坐标
    xor     edx, edx
    div     r13d                     ; eax=行, edx=列
    mov     ebp, eax                 ; r
    mov     r10d, edx                ; c
    ; 目标判断
    mov     eax, r12d
    dec     eax
    cmp     ebp, eax
    jne     .chk
    mov     eax, r13d
    dec     eax
    cmp     r10d, eax
    je      .yes
.chk:
    xor     ecx, ecx                 ; 0:上 1:下 2:左 3:右
.dir:
    cmp     ecx, 4
    jge     .bfs
    mov     esi, ebp
    mov     edi, r10d
    test    ecx, ecx
    jnz     .d1
    dec     esi
    jmp     .dd
.d1:
    cmp     ecx, 1
    jne     .d2
    inc     esi
    jmp     .dd
.d2:
    cmp     ecx, 2
    jne     .d3
    dec     edi
    jmp     .dd
.d3:
    inc     edi
.dd:
    cmp     esi, 0
    jl      .dn
    cmp     esi, r12d
    jge     .dn
    cmp     edi, 0
    jl      .dn
    cmp     edi, r13d
    jge     .dn
    mov     eax, esi
    imul    eax, r13d
    add     eax, edi
    cdqe
    lea     r8, [rel vis31]
    cmp     byte [r8 + rax], 0
    jne     .dn
    ; 高度差（heights 按行索引）
    movsxd  rax, ebp
    mov     rax, [rbx + rax*8]       ; 当前行指针
    movsxd  rdx, r10d
    mov     r9d, [rax + rdx*4]       ; 当前高度
    movsxd  rax, esi
    mov     rax, [rbx + rax*8]       ; 邻居行指针
    movsxd  rdx, edi
    mov     eax, [rax + rdx*4]       ; 邻居高度
    sub     eax, r9d
    mov     edx, eax
    sar     edx, 31
    xor     eax, edx
    sub     eax, edx                 ; |差|
    cmp     eax, r14d
    jg      .dn
    ; 入队
    mov     eax, esi
    imul    eax, r13d
    add     eax, edi
    cdqe
    lea     r8, [rel vis31]
    mov     byte [r8 + rax], 1
    mov     edx, [rel tail31]
    movsxd  rdx, edx
    lea     r8, [rel que31]
    mov     [r8 + rdx*4], eax
    inc     dword [rel tail31]
.dn:
    inc     ecx
    jmp     .dir
.yes:
    mov     eax, 1
    jmp     .ret
.no:
    xor     eax, eax
.ret:
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
