; LeetCode 3342. Find Minimum Time to Reach Last Room II
; int minTimeToReach(int **moveTime, int moveTimeSize, int *moveTimeColSize)
; 与 3341 相同，但第 1、3、5... 次移动耗时 1 秒，第 2、4、6... 次耗时 2 秒。
; 因为每走一步 (r+c) 的奇偶性就翻转，所以进入格子 (nr,nc) 的耗时只取决于
; 目标格子的奇偶性：坐标为奇数则 +1，偶数则 +2。用带二叉堆的 Dijkstra。
;
; System V AMD64 ABI: rdi = moveTime, esi = 行数, rdx = 列数数组

default rel

%macro RELAX2 2
    mov     eax, dword [rsp + 16]   ; r
    add     eax, %1
    js      %%skip
    cmp     eax, r12d
    jge     %%skip
    mov     ecx, dword [rsp + 20]   ; c
    add     ecx, %2
    js      %%skip
    cmp     ecx, r13d
    jge     %%skip
    imul    eax, r13d
    add     eax, ecx                ; v = nr * m + nc
    mov     edx, dword [rsp + 16]
    add     edx, %1
    mov     rdx, qword [r15 + rdx*8]
    mov     edx, dword [rdx + rcx*4] ; moveTime[nr][nc]
    mov     r8, qword [rsp + 24]    ; dist[u]
    cmp     r8, rdx
    cmovl   r8, rdx                 ; max(dist[u], moveTime[v])
    mov     r9d, dword [rsp + 16]
    add     r9d, %1
    add     r9d, ecx                ; nr + nc
    test    r9d, 1
    jnz     %%odd
    add     r8, 2                   ; 偶数坐标：本次移动是第偶数步
    jmp     %%cost_done
%%odd:
    add     r8, 1
%%cost_done:
    mov     r9, qword [rbx + rax*8]
    cmp     r8, r9
    jge     %%skip
    mov     qword [rbx + rax*8], r8

    ; push(v) 到二叉堆
    mov     edx, dword [rsp + 8]
    mov     rcx, qword [rsp]
    mov     dword [rcx + rdx*4], eax
    inc     dword [rsp + 8]
%%sift:
    test    edx, edx
    jz      %%skip
    mov     esi, edx
    dec     esi
    shr     esi, 1                  ; parent
    mov     r8d, dword [rcx + rdx*4]
    mov     r9d, dword [rcx + rsi*4]
    mov     r10, qword [rbx + r8*8]
    mov     r11, qword [rbx + r9*8]
    cmp     r10, r11
    jge     %%skip
    mov     dword [rcx + rdx*4], r9d
    mov     dword [rcx + rsi*4], r8d
    mov     edx, esi
    jmp     %%sift
%%skip:
%endmacro

section .bss
align 8
d2_dist:
    resq 1000000
d2_vis:
    resb 1000000
d2_heap:
    resd 4200000

section .text
global minTimeToReach
minTimeToReach:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 48

    mov     r15, rdi                ; moveTime
    mov     r12d, esi               ; n
    mov     r13d, dword [rdx]       ; m
    mov     eax, r12d
    imul    eax, r13d
    mov     r14d, eax               ; total

    lea     rbx, [rel d2_dist]
    lea     rbp, [rel d2_vis]

    ; 清空访问标记与 dist
    mov     rdi, rbp
    xor     eax, eax
    mov     ecx, r14d
    rep stosb

    mov     rdi, rbx
    mov     rax, 0x7fffffffffffffff
    mov     ecx, r14d
    rep stosq
    mov     qword [rbx], 0

    lea     rax, [rel d2_heap]
    mov     qword [rsp], rax        ; heap base
    mov     dword [rsp + 8], 1      ; heap size
    mov     dword [rax], 0          ; push(0)

.mainloop:
    cmp     dword [rsp + 8], 0
    jle     .finish

    ; 弹出堆顶
    mov     rcx, qword [rsp]
    mov     edx, dword [rcx]
    mov     dword [rsp + 32], edx   ; u
    mov     eax, dword [rsp + 8]
    dec     eax                     ; newsize
    mov     r8d, dword [rcx + rax*4]
    mov     dword [rcx], r8d
    mov     dword [rsp + 8], eax

    xor     esi, esi
.siftdown:
    lea     r9d, [rsi + rsi + 1]
    cmp     r9d, eax
    jge     .sift_done
    mov     r10d, r9d
    lea     r11d, [r9 + 1]
    cmp     r11d, eax
    jge     .have_best
    mov     edi, dword [rcx + r11*4]
    mov     edx, dword [rcx + r9*4]
    mov     rdi, qword [rbx + rdi*8]
    mov     rdx, qword [rbx + rdx*8]
    cmp     rdi, rdx
    jge     .have_best
    mov     r10d, r11d
.have_best:
    mov     edi, dword [rcx + r10*4]
    mov     edx, dword [rcx + rsi*4]
    mov     rdi, qword [rbx + rdi*8]
    mov     rdx, qword [rbx + rdx*8]
    cmp     rdi, rdx
    jge     .sift_done
    mov     edx, dword [rcx + r10*4]
    mov     r11d, dword [rcx + rsi*4]
    mov     dword [rcx + r10*4], r11d
    mov     dword [rcx + rsi*4], edx
    mov     esi, r10d
    jmp     .siftdown
.sift_done:

    mov     eax, dword [rsp + 32]
    cmp     byte [rbp + rax], 0
    jne     .mainloop               ; 过期堆项
    mov     ecx, r14d
    dec     ecx
    cmp     eax, ecx
    je      .finish

    mov     byte [rbp + rax], 1

    ; r = u / m, c = u % m
    xor     edx, edx
    div     r13d
    mov     dword [rsp + 16], eax
    mov     dword [rsp + 20], edx
    mov     ecx, dword [rsp + 32]
    mov     rax, qword [rbx + rcx*8]
    mov     qword [rsp + 24], rax   ; dist[u]

    RELAX2  -1, 0
    RELAX2   1, 0
    RELAX2   0, -1
    RELAX2   0, 1
    jmp     .mainloop

.finish:
    mov     ecx, r14d
    dec     ecx
    mov     rax, qword [rbx + rcx*8]

    add     rsp, 48
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
