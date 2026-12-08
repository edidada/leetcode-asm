; LeetCode 3341. Find Minimum Time to Reach Last Room I
; int minTimeToReach(int **moveTime, int moveTimeSize, int *moveTimeColSize)
; 网格最短路：到达相邻房间固定花费 1 秒，且进入时间不能早于 moveTime。
; 用 O(V²) 的 Dijkstra（V <= 2500）。
;
; System V AMD64 ABI: rdi = moveTime, esi = 行数, rdx = 列数数组

default rel

%macro RELAX1 2
    mov     eax, dword [rsp]        ; r
    add     eax, %1
    js      %%skip
    cmp     eax, r12d
    jge     %%skip
    mov     ecx, dword [rsp + 4]    ; c
    add     ecx, %2
    js      %%skip
    cmp     ecx, r13d
    jge     %%skip
    imul    eax, r13d
    add     eax, ecx                ; v = nr * m + nc
    mov     edx, dword [rsp]
    add     edx, %1
    mov     rdx, qword [r15 + rdx*8]
    mov     edx, dword [rdx + rcx*4] ; moveTime[nr][nc]
    mov     r8, qword [rsp + 8]     ; dist[u]
    cmp     r8, rdx
    cmovl   r8, rdx                 ; max(dist[u], moveTime[v])
    inc     r8                      ; + 1 秒
    mov     r11, qword [rbx + rax*8]
    cmp     r8, r11
    jge     %%skip
    mov     qword [rbx + rax*8], r8
%%skip:
%endmacro

section .bss
align 8
d1_dist:
    resq 2505
d1_vis:
    resb 2505

section .text
global minTimeToReach
minTimeToReach:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     r15, rdi                ; moveTime
    mov     r12d, esi               ; n
    mov     r13d, dword [rdx]       ; m
    mov     eax, r12d
    imul    eax, r13d
    mov     r14d, eax               ; total

    lea     rbx, [rel d1_dist]
    lea     rbp, [rel d1_vis]

    ; 清空访问标记
    mov     rdi, rbp
    xor     eax, eax
    mov     ecx, r14d
    rep stosb

    ; dist 初始化为无穷大
    mov     rdi, rbx
    mov     rax, 0x7fffffffffffffff
    mov     ecx, r14d
    rep stosq
    mov     qword [rbx], 0

    mov     r9d, r14d               ; 最多迭代 V 次
.outer:
    test    r9d, r9d
    jle     .finish

    ; 找未访问且 dist 最小的结点
    mov     rax, 0x7fffffffffffffff
    mov     r10d, -1
    xor     ecx, ecx
.find:
    cmp     ecx, r14d
    jge     .find_done
    cmp     byte [rbp + rcx], 0
    jne     .find_next
    mov     rdx, qword [rbx + rcx*8]
    cmp     rdx, rax
    jae     .find_next
    mov     rax, rdx
    mov     r10d, ecx
.find_next:
    inc     ecx
    jmp     .find
.find_done:
    cmp     r10d, -1
    je      .finish
    mov     eax, r14d
    dec     eax
    cmp     r10d, eax
    je      .finish

    mov     byte [rbp + r10], 1

    ; r = u / m, c = u % m
    mov     eax, r10d
    xor     edx, edx
    div     r13d
    mov     dword [rsp], eax        ; r
    mov     dword [rsp + 4], edx    ; c
    mov     r11, qword [rbx + r10*8]
    mov     qword [rsp + 8], r11    ; dist[u]

    RELAX1  -1, 0
    RELAX1   1, 0
    RELAX1   0, -1
    RELAX1   0, 1

    dec     r9d
    jmp     .outer

.finish:
    mov     ecx, r14d
    dec     ecx
    mov     rax, qword [rbx + rcx*8]

    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
