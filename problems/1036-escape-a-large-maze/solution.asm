; LeetCode 1036. Escape a Large Maze
; bool isEscapePossible(int** blocked, int blockedSize, int* blockedColSize,
;                       int* source, int sourceSize, int* target, int targetSize)
;
; 关键结论：blocked 最多 200 个点，能把一个出发点完全围死的最大面积是
; 200*199/2 = 19900。所以从某点 BFS，只要可达格子数超过 20000，
; 它就一定能冲出包围。两次 BFS（源到目标、目标到源）都"或到达或冲出"才返回 true。
;
; 坐标打包成 r<<20|c，哈希表用 65536 个槽做开放寻址去重。

section .rodata
align 4
em_dr: dd 0, 0, 1, -1
em_dc: dd 1, -1, 0, 0

section .bss
align 8
em_set: resq 65536
em_q:   resq 20050
em_bk:  resq 210

section .text
; em_bfs(rdi=源打包, rsi=目标打包, rdx=阻挡数组, ecx=阻挡数) -> eax 1到达/2冲出/0困死
em_bfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 40
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    mov     r15d, ecx

    lea     rdi, [rel em_set]
    xor     eax, eax
    mov     ecx, 65536
    rep stosq

    lea     rdi, [rel em_q]
    mov     [rdi], r12
    mov     rax, r12
    inc     rax
    mov     r8, rax
    mov     rcx, 0x9E3779B97F4A7C15
    imul    r8, rcx
    shr     r8, 48
    lea     r9, [rel em_set]
.pi:
    mov     r10, [r9 + r8*8]
    test    r10, r10
    jz      .pins
    inc     r8
    and     r8, 65535
    jmp     .pi
.pins:
    mov     [r9 + r8*8], rax

    xor     ebx, ebx
    mov     ebp, 1
.l:
    cmp     ebx, ebp
    jge     .enclosed
    lea     r9, [rel em_q]
    movsxd  rcx, ebx
    mov     rax, [r9 + rcx*8]
    inc     ebx
    mov     rdx, rax
    shr     rdx, 20
    mov     [rsp + 0], edx
    and     eax, 0xFFFFF
    mov     [rsp + 4], eax
    xor     r11d, r11d
.dir:
    cmp     r11d, 4
    jge     .l
    movsxd  rcx, r11d
    lea     r8, [rel em_dr]
    mov     eax, [r8 + rcx*4]
    add     eax, [rsp + 0]
    mov     edx, eax
    lea     r8, [rel em_dc]
    mov     eax, [r8 + rcx*4]
    add     eax, [rsp + 4]
    mov     r10d, eax
    test    edx, edx
    js      .dn
    cmp     edx, 1000000
    jge     .dn
    test    r10d, r10d
    js      .dn
    cmp     r10d, 1000000
    jge     .dn
    movsxd  rax, edx
    shl     rax, 20
    movsxd  rcx, r10d
    or      rax, rcx
    xor     r9d, r9d
.bl:
    cmp     r9d, r15d
    jge     .bld
    lea     r8, [rel em_bk]
    movsxd  rcx, r9d
    cmp     [r8 + rcx*8], rax
    je      .dn
    inc     r9d
    jmp     .bl
.bld:
    mov     r8, rax
    inc     r8
    mov     rcx, r8
    mov     rdx, 0x9E3779B97F4A7C15
    imul    rcx, rdx
    shr     rcx, 48
    lea     r9, [rel em_set]
.pr:
    mov     rdx, [r9 + rcx*8]
    test    rdx, rdx
    jz      .new
    cmp     rdx, r8
    je      .dn
    inc     rcx
    and     rcx, 65535
    jmp     .pr
.new:
    mov     [r9 + rcx*8], r8
    lea     r9, [rel em_q]
    movsxd  rcx, ebp
    mov     [r9 + rcx*8], rax
    inc     ebp
    cmp     rax, r13
    je      .reached
    cmp     ebp, 20000
    jg      .escaped
.dn:
    inc     r11d
    jmp     .dir
.enclosed:
    xor     eax, eax
    jmp     .out
.reached:
    mov     eax, 1
    jmp     .out
.escaped:
    mov     eax, 2
.out:
    add     rsp, 40
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

global isEscapePossible
isEscapePossible:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rcx
    mov     r14, r9

    xor     ecx, ecx
.b:
    cmp     ecx, r12d
    jge     .bd
    mov     rax, [rbx + rcx*8]
    movsxd  rdx, dword [rax]
    shl     rdx, 20
    mov     r8d, [rax + 4]
    or      rdx, r8
    lea     r9, [rel em_bk]
    movsxd  r10, ecx
    mov     [r9 + r10*8], rdx
    inc     ecx
    jmp     .b
.bd:
    movsxd  rdi, dword [r13]
    shl     rdi, 20
    mov     eax, [r13 + 4]
    or      rdi, rax
    movsxd  rsi, dword [r14]
    shl     rsi, 20
    mov     eax, [r14 + 4]
    or      rsi, rax
    lea     rdx, [rel em_bk]
    mov     ecx, r12d
    call    em_bfs
    test    eax, eax
    jz      .no

    movsxd  rdi, dword [r14]
    shl     rdi, 20
    mov     eax, [r14 + 4]
    or      rdi, rax
    movsxd  rsi, dword [r13]
    shl     rsi, 20
    mov     eax, [r13 + 4]
    or      rsi, rax
    lea     rdx, [rel em_bk]
    mov     ecx, r12d
    call    em_bfs
    test    eax, eax
    jz      .no
    mov     eax, 1
    jmp     .o
.no:
    xor     eax, eax
.o:
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits