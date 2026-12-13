; LeetCode 542. 01 Matrix
; int **updateMatrix(int **mat, int matSize, int *matColSize, int *returnSize, int **returnColumnSizes)
;
; 多源 BFS：所有 0 入队，向外扩散一层距离 +1。

default rel

extern malloc

section .bss
align 4
d542: resd 10001
q542: resd 10001

section .text

global updateMatrix
updateMatrix:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40

    mov     r12, rdi                 ; mat
    mov     [rsp + 8], esi           ; m
    movsxd  rax, dword [rdx]
    mov     [rsp + 16], eax          ; n
    mov     [rsp + 24], rcx          ; returnSize
    mov     [rsp + 32], r8           ; returnColumnSizes

    mov     r13d, [rsp + 16]
    mov     eax, esi
    imul    eax, r13d
    mov     [rsp], eax               ; total
    lea     r14, [rel d542]
    lea     r15, [rel q542]

    xor     ecx, ecx
.init:
    cmp     ecx, [rsp]
    jge     .initd
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], -1
    inc     ecx
    jmp     .init
.initd:
    xor     ebx, ebx                 ; tail
    xor     r8d, r8d                 ; r
.r:
    cmp     r8d, [rsp + 8]
    jge     .rd
    xor     r9d, r9d                 ; c
.c:
    cmp     r9d, r13d
    jge     .cd
    movsxd  rax, r8d
    mov     rdx, [r12 + rax*8]
    movsxd  rax, r9d
    cmp     dword [rdx + rax*4], 0
    jne     .cn
    mov     eax, r8d
    imul    eax, r13d
    add     eax, r9d
    movsxd  rdx, eax
    mov     dword [r14 + rdx*4], 0
    movsxd  rdx, ebx
    mov     [r15 + rdx*4], eax
    inc     ebx
.cn:
    inc     r9d
    jmp     .c
.cd:
    inc     r8d
    jmp     .r
.rd:
    xor     ebp, ebp                 ; head
.bfs:
    cmp     ebp, ebx
    jge     .bfsd
    movsxd  rax, ebp
    mov     r8d, [r15 + rax*4]       ; idx
    inc     ebp
    mov     eax, r8d
    xor     edx, edx
    div     r13d                     ; eax = r, edx = c
    mov     r9d, eax                 ; r
    mov     r10d, edx                ; c
    movsxd  rax, r8d
    mov     r11d, [r14 + rax*4]      ; dist
    ; 上
    test    r9d, r9d
    jz      .no_up
    mov     eax, r8d
    sub     eax, r13d
    call    relax542
.no_up:
    ; 下
    mov     eax, r9d
    inc     eax
    cmp     eax, [rsp + 8]
    jge     .no_down
    mov     eax, r8d
    add     eax, r13d
    call    relax542
.no_down:
    ; 左
    test    r10d, r10d
    jz      .no_left
    mov     eax, r8d
    dec     eax
    call    relax542
.no_left:
    ; 右
    mov     eax, r10d
    inc     eax
    cmp     eax, r13d
    jge     .no_right
    mov     eax, r8d
    inc     eax
    call    relax542
.no_right:
    jmp     .bfs

.bfsd:
    ; 结果矩阵
    movsxd  rdi, dword [rsp]
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r12, rax                 ; 数据块
    movsxd  rdi, dword [rsp + 8]
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     r13, rax                 ; 行指针数组
    movsxd  rdi, dword [rsp + 8]
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     rbp, rax                 ; 列宽数组

    xor     ecx, ecx
.fill:
    cmp     ecx, [rsp]
    jge     .filld
    movsxd  rax, ecx
    mov     edx, [r14 + rax*4]
    mov     [r12 + rax*4], edx
    inc     ecx
    jmp     .fill
.filld:
    xor     ecx, ecx
.rows:
    cmp     ecx, [rsp + 8]
    jge     .rowsd
    movsxd  rax, ecx
    imul    eax, dword [rsp + 16]
    movsxd  rax, eax
    lea     rdx, [r12 + rax*4]
    movsxd  rax, ecx
    mov     [r13 + rax*8], rdx
    movsxd  rdx, ecx
    mov     eax, [rsp + 16]
    mov     [rbp + rdx*4], eax
    inc     ecx
    jmp     .rows
.rowsd:
    mov     rax, [rsp + 24]
    mov     ecx, [rsp + 8]
    mov     [rax], ecx
    mov     rax, [rsp + 32]
    mov     [rax], rbp
    mov     rax, r13
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .text

; eax = 邻居下标；r11d = 当前距离；r14 = dist；r15 = 队列；ebx = tail
relax542:
    movsxd  rdx, eax
    cmp     dword [r14 + rdx*4], -1
    jne     .skip
    lea     ecx, [r11 + 1]
    mov     [r14 + rdx*4], ecx
    movsxd  rcx, ebx
    mov     [r15 + rcx*4], eax
    inc     ebx
.skip:
    ret
