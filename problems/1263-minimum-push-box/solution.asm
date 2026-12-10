; LeetCode 1263. Minimum Push Box
; int minPushBox(char** grid, int gridSize, int* gridColSize)
;
; 状态 = (箱子位置, 人位置)。人走动代价 0，推箱子代价 1 → 0-1 BFS（分层队列）。
; 用两段队列：当前层队首出队，代价 0 的邻居塞回当前层队尾，代价 1 的塞进下一层。

%macro MOVE_DIR 2
    mov     r9d, ecx
    add     r9d, %2                   ; npc
    mov     eax, ebp
    add     eax, %1                   ; npr
    test    eax, eax
    js      %%skip
    cmp     eax, r12d
    jge     %%skip
    test    r9d, r9d
    js      %%skip
    cmp     r9d, r13d
    jge     %%skip
    movsxd  rsi, eax
    mov     rsi, [rbx + rsi*8]
    movsxd  rdx, r9d
    cmp     byte [rsi + rdx], 35      ; '#'
    je      %%skip
    cmp     eax, r10d
    jne     %%free
    cmp     r9d, r11d
    jne     %%free
    ; ---- 推箱子
    mov     eax, r10d
    add     eax, %1
    test    eax, eax
    js      %%skip
    cmp     eax, r12d
    jge     %%skip
    mov     edx, r11d
    add     edx, %2
    test    edx, edx
    js      %%skip
    cmp     edx, r13d
    jge     %%skip
    movsxd  rsi, eax
    mov     rsi, [rbx + rsi*8]
    movsxd  rdx, edx
    cmp     byte [rsi + rdx], 35
    je      %%skip
    imul    eax, r13d
    add     eax, edx                  ; 新箱子位置
    mov     [rsp+44], eax
    imul    eax, [rsp+20]             ; * P
    add     eax, [rsp+36]             ; + 原箱子位置（人站到箱子处）
    ; 命中目标？
    mov     edx, [rsp+44]
    cmp     edx, [rsp+12]
    je      %%hit
    cmp     dword [rdi + rax*4], -1
    jne     %%skip
    mov     dword [rdi + rax*4], 0
    mov     ecx, [rsp+28]
    mov     [r15 + rcx*4], eax
    inc     ecx
    mov     [rsp+28], ecx
    jmp     %%skip
%%hit:
    mov     eax, [rsp+32]
    inc     eax
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret
%%free:
    imul    eax, r13d
    add     eax, r9d                  ; 人的新位置
    mov     edx, [rsp+36]
    imul    edx, [rsp+20]
    add     eax, edx                  ; 新状态
    cmp     dword [rdi + rax*4], -1
    jne     %%skip
    mov     dword [rdi + rax*4], 0
    mov     edx, [rsp+24]
    mov     [r14 + rdx*4], eax
    inc     edx
    mov     [rsp+24], edx
%%skip:
%endmacro

section .bss
align 16
dist63: resd 160000
qa63:   resd 160000
qb63:   resd 160000

section .text
global minPushBox
minPushBox:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 56

    mov     rbx, rdi                  ; grid
    mov     r12d, esi                 ; rows
    mov     r13d, [rdx]               ; cols
    mov     [rsp], r12d
    mov     [rsp+4], r13d
    mov     eax, r12d
    imul    eax, r13d
    mov     [rsp+20], eax             ; P

    ; 扫描 S / T / B
    mov     dword [rsp+8], 0
    mov     dword [rsp+12], 0
    mov     dword [rsp+16], 0
    xor     r8d, r8d
.sr:
    cmp     r8d, r12d
    jge     .scand
    mov     rax, [rbx + r8*8]
    xor     r9d, r9d
.sc:
    cmp     r9d, r13d
    jge     .srn
    movzx   ecx, byte [rax + r9]
    mov     edx, r8d
    imul    edx, r13d
    add     edx, r9d                  ; 该格一维下标
    cmp     ecx, 83                   ; 'S'
    jne     .n1
    mov     [rsp+8], edx
    jmp     .scn
.n1:
    cmp     ecx, 84                   ; 'T'
    jne     .n2
    mov     [rsp+12], edx
    jmp     .scn
.n2:
    cmp     ecx, 66                   ; 'B'
    jne     .scn
    mov     [rsp+16], edx
.scn:
    inc     r9d
    jmp     .sc
.srn:
    inc     r8d
    jmp     .sr
.scand:

    lea     rdi, [rel dist63]
    mov     ecx, [rsp+20]
    imul    ecx, ecx
    mov     eax, -1
    rep stosd

    lea     rdi, [rel dist63]
    lea     r14, [rel qa63]
    lea     r15, [rel qb63]

    mov     eax, [rsp+16]
    imul    eax, [rsp+20]
    add     eax, [rsp+8]              ; 初始状态
    movsxd  rcx, eax
    mov     dword [rdi + rcx*4], 0
    mov     [r14], eax
    mov     dword [rsp+24], 1         ; 当前层长度
    mov     dword [rsp+28], 0         ; 下一层长度
    mov     dword [rsp+32], 0         ; 推箱子次数

.lvl:
    mov     eax, [rsp+24]
    test    eax, eax
    jz      .fail
    xor     r8d, r8d                  ; head
.h:
    cmp     r8d, [rsp+24]
    jge     .lvldone
    mov     ecx, [r14 + r8*4]         ; 状态
    inc     r8d
    mov     eax, ecx
    xor     edx, edx
    div     dword [rsp+20]            ; eax=box, edx=player
    mov     [rsp+36], eax
    mov     [rsp+40], edx
    mov     eax, [rsp+36]
    cmp     eax, [rsp+12]             ; 箱子是否已在目标（起点即目标）
    je      .zero
    xor     edx, edx
    div     r13d
    mov     r10d, eax                 ; br
    mov     r11d, edx                 ; bc
    mov     eax, [rsp+40]
    xor     edx, edx
    div     r13d
    mov     ebp, eax                  ; pr
    mov     ecx, edx                  ; pc
    MOVE_DIR -1, 0
    MOVE_DIR 1, 0
    MOVE_DIR 0, -1
    MOVE_DIR 0, 1
    jmp     .h
.zero:
    mov     eax, [rsp+32]
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret
.lvldone:
    ; 交换两层
    mov     eax, [rsp+28]
    mov     [rsp+24], eax
    mov     dword [rsp+28], 0
    mov     rax, r14
    mov     r14, r15
    mov     r15, rax
    inc     dword [rsp+32]
    jmp     .lvl
.fail:
    mov     eax, -1
    add     rsp, 56
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits