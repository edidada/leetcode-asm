; LeetCode 749. Contain Virus
; int containVirus(int **isInfected, int isInfectedSize, int *isInfectedColSize)
;
; 逐日模拟：
;   1. BFS 找出所有 1 连通区域，统计每个区域"唯一接壤空格"数量；
;   2. 选接壤空格最多的区域，建墙数累加该数量，并把该区域全部标为 -1（已隔离）；
;   3. 其余区域把接壤的空格全部变成 1（夜间扩散）；
;   4. 直到没有区域为止。

default rel
%define MAXC 2500

section .bss
align 4
g_grid:  resd MAXC
g_mark:  resd MAXC
g_q:     resd MAXC
g_nb:    resd MAXC*4
g_nbtok: resd MAXC
g_nbrid: resd MAXC
g_nbcnt: resd MAXC+4
g_rs:    resd MAXC+4
g_cells: resd MAXC
g_tok:   resd 1
g_scan:  resd 1
g_head:  resd 1
g_tail:  resd 1
g_ctop:  resd 1
g_rid:   resd 1
g_k:     resd 1
g_best:  resd 1
g_r:     resd 1

%macro SPREAD 1
    mov     eax, [r10 + rcx + %1]
    test    eax, eax
    js      %%skip
    movsxd  rax, eax
    cmp     dword [rbp + rax*4], 0
    jne     %%skip
    mov     dword [rbp + rax*4], 1
%%skip:
%endmacro

section .text
global containVirus
containVirus:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; isInfected
    mov     r12d, esi               ; rows
    mov     r13d, [rdx]             ; cols
    mov     eax, r12d
    imul    eax, r13d
    mov     r14d, eax               ; 总格数
    lea     rbp, [rel g_grid]
    lea     r9,  [rel g_mark]
    lea     r10, [rel g_nb]
    lea     r11, [rel g_nbtok]
    lea     r8,  [rel g_q]
    xor     r15d, r15d              ; 建墙总数

    ; 拷贝网格
    xor     edi, edi
.cp_row:
    cmp     edi, r12d
    jge     .buildnb
    movsxd  rax, edi
    mov     rsi, [rbx + rax*8]
    mov     eax, edi
    imul    eax, r13d
    xor     ecx, ecx
.cp_col:
    cmp     ecx, r13d
    jge     .cp_next
    mov     edx, [rsi + rcx*4]
    add     eax, ecx
    mov     [rbp + rax*4], edx
    sub     eax, ecx
    inc     ecx
    jmp     .cp_col
.cp_next:
    inc     edi
    jmp     .cp_row

    ; 预计算四邻居表
.buildnb:
    xor     edi, edi
.b_row:
    cmp     edi, r12d
    jge     .dayinit
    mov     eax, edi
    imul    eax, r13d
    xor     ecx, ecx
.b_col:
    cmp     ecx, r13d
    jge     .b_next
    add     eax, ecx
    mov     edx, eax
    shl     edx, 4
    mov     dword [r10 + rdx], -1
    mov     dword [r10 + rdx + 4], -1
    mov     dword [r10 + rdx + 8], -1
    mov     dword [r10 + rdx + 12], -1
    test    edi, edi
    jz      .no_up
    mov     esi, eax
    sub     esi, r13d
    mov     [r10 + rdx], esi
.no_up:
    mov     esi, edi
    inc     esi
    cmp     esi, r12d
    jge     .no_down
    mov     esi, eax
    add     esi, r13d
    mov     [r10 + rdx + 4], esi
.no_down:
    test    ecx, ecx
    jz      .no_left
    mov     esi, eax
    dec     esi
    mov     [r10 + rdx + 8], esi
.no_left:
    mov     esi, ecx
    inc     esi
    cmp     esi, r13d
    jge     .no_right
    mov     esi, eax
    inc     esi
    mov     [r10 + rdx + 12], esi
.no_right:
    sub     eax, ecx
    inc     ecx
    jmp     .b_col
.b_next:
    inc     edi
    jmp     .b_row

.dayinit:
    lea     rbx, [rel g_nbcnt]
    lea     r12, [rel g_cells]
    lea     r13, [rel g_rs]
    mov     dword [rel g_tok], 0

.day:
    inc     dword [rel g_tok]
    mov     rdi, r9
    xor     eax, eax
    mov     ecx, r14d
    rep     stosd
    mov     dword [rel g_rid], 0
    mov     dword [rel g_rs], 0
    mov     dword [rel g_ctop], 0
    mov     dword [rel g_scan], 0
.scan:
    mov     ecx, [rel g_scan]
    cmp     ecx, r14d
    jge     .after_scan
    movsxd  rax, ecx
    cmp     dword [r9 + rax*4], 0
    jne     .scan_next
    cmp     dword [rbp + rax*4], 1
    jne     .scan_next
    inc     dword [rel g_rid]
    mov     esi, [rel g_rid]
    movsxd  rsi, esi
    mov     edi, [rel g_ctop]
    mov     [r13 + rsi*4], edi
    mov     [r13 + rsi*4 + 4], edi
    mov     dword [rbx + rsi*4], 0
    mov     [r9 + rax*4], esi
    mov     [r8], ecx
    mov     dword [rel g_head], 0
    mov     dword [rel g_tail], 1
.bfs:
    mov     eax, [rel g_head]
    cmp     eax, [rel g_tail]
    jge     .region_done
    movsxd  rcx, eax
    mov     edi, [r8 + rcx*4]
    inc     dword [rel g_head]
    mov     ecx, [rel g_ctop]
    movsxd  rcx, ecx
    mov     [r12 + rcx*4], edi
    inc     dword [rel g_ctop]
    mov     ecx, edi
    shl     ecx, 4
    mov     dword [rel g_k], 0
.kloop:
    mov     edx, [rel g_k]
    cmp     edx, 4
    jge     .bfs
    lea     rax, [rcx + rdx*4]
    mov     esi, [r10 + rax]
    test    esi, esi
    js      .knext
    movsxd  rax, esi
    cmp     dword [rbp + rax*4], 1
    jne     .kfree
    cmp     dword [r9 + rax*4], 0
    jne     .knext
    mov     edi, [rel g_rid]
    mov     [r9 + rax*4], edi
    mov     edi, [rel g_tail]
    movsxd  rdi, edi
    mov     [r8 + rdi*4], esi
    inc     dword [rel g_tail]
    jmp     .knext
.kfree:
    cmp     dword [rbp + rax*4], 0
    jne     .knext
    mov     esi, [rel g_tok]
    cmp     [r11 + rax*4], esi
    jne     .knew
    mov     esi, [rel g_rid]
    lea     rdi, [rel g_nbrid]
    cmp     [rdi + rax*4], esi
    je      .knext
    mov     [rdi + rax*4], esi
    jmp     .kinc
.knew:
    mov     [r11 + rax*4], esi
    mov     esi, [rel g_rid]
    lea     rdi, [rel g_nbrid]
    mov     [rdi + rax*4], esi
.kinc:
    mov     edi, [rel g_rid]
    movsxd  rdi, edi
    inc     dword [rbx + rdi*4]
.knext:
    inc     dword [rel g_k]
    jmp     .kloop
.region_done:
    mov     esi, [rel g_rid]
    movsxd  rsi, esi
    mov     edi, [rel g_ctop]
    mov     [r13 + rsi*4 + 4], edi
    jmp     .scan_next
.scan_next:
    inc     dword [rel g_scan]
    jmp     .scan

.after_scan:
    mov     eax, [rel g_rid]
    test    eax, eax
    jz      .done
    mov     ecx, 1
    movsxd  rax, ecx
    mov     esi, [rbx + rax*4]
    mov     edx, 2
.pick:
    cmp     edx, [rel g_rid]
    jg      .picked
    movsxd  rax, edx
    mov     eax, [rbx + rax*4]
    cmp     eax, esi
    jle     .pick_next
    mov     esi, eax
    mov     ecx, edx
.pick_next:
    inc     edx
    jmp     .pick
.picked:
    add     r15d, esi
    mov     [rel g_best], ecx
    movsxd  rax, ecx
    mov     edi, [r13 + rax*4]
    mov     esi, [r13 + rax*4 + 4]
.qloop:
    cmp     edi, esi
    jge     .spread
    movsxd  rax, edi
    mov     ecx, [r12 + rax*4]
    movsxd  rcx, ecx
    mov     dword [rbp + rcx*4], -1
    inc     edi
    jmp     .qloop
.spread:
    mov     dword [rel g_r], 1
.sr:
    mov     edx, [rel g_r]
    cmp     edx, [rel g_rid]
    jg      .day
    cmp     edx, [rel g_best]
    je      .sr_next
    movsxd  rdx, edx
    mov     edi, [r13 + rdx*4]
    mov     esi, [r13 + rdx*4 + 4]
.sr_cell:
    cmp     edi, esi
    jge     .sr_next
    movsxd  rdx, edi
    mov     eax, [r12 + rdx*4]
    mov     ecx, eax
    shl     ecx, 4
    SPREAD 0
    SPREAD 4
    SPREAD 8
    SPREAD 12
    inc     edi
    jmp     .sr_cell
.sr_next:
    inc     dword [rel g_r]
    jmp     .sr
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits