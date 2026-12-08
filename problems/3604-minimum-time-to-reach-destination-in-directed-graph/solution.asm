; LeetCode 3604. Minimum Time to Reach Destination in Directed Graph
; int *minTime(int n, int **edges, int edgesSize, int *edgesColSize, int *returnSize)
; 边上带有可用时间窗口 [start, end]：在时刻 t 可等待到 max(t, start) 再出发，
; 若 max(t, start) > end 则该边暂时不可用。用 Dijkstra 求最短路。
;
; 返回单元素静态数组（returnSize = 1），不可达时为 -1。
;
; System V AMD64 ABI: rdi = n, rsi = edges, edx = edgesSize,
;                     rcx = edgesColSize, r8 = returnSize

default rel

section .bss
align 8
head:   resd 100005
dest:     resd 100005
tstart: resd 100005
tend:   resd 100005
enxt:   resd 100005
dist:   resq 100005
heap:   resq 200020
hsize:  resd 1
out:    resd 1

section .text
; 把 rax 压入最小堆
heap_push:
    lea     rdx, [rel heap]
    mov     ecx, [rel hsize]
    mov     [rdx + rcx*8], rax
    mov     r8d, ecx
.up:
    test    r8d, r8d
    jz      .done
    mov     r9d, r8d
    dec     r9d
    shr     r9d, 1
    mov     r10, [rdx + r9*8]
    mov     r11, [rdx + r8*8]
    cmp     r10, r11
    jle     .done
    mov     [rdx + r9*8], r11
    mov     [rdx + r8*8], r10
    mov     r8d, r9d
    jmp     .up
.done:
    inc     ecx
    mov     [rel hsize], ecx
    ret

; 弹出堆顶到 rax
heap_pop:
    lea     rdx, [rel heap]
    mov     ecx, [rel hsize]
    mov     rax, [rdx]
    dec     ecx
    mov     [rel hsize], ecx
    test    ecx, ecx
    jz      .done
    mov     r10, [rdx + rcx*8]
    mov     [rdx], r10
    xor     r8d, r8d
.down:
    lea     r9d, [r8 + r8 + 1]
    cmp     r9d, ecx
    jge     .done
    mov     r11d, r9d
    inc     r11d
    cmp     r11d, ecx
    jge     .no_right
    mov     rsi, [rdx + r9*8]
    mov     rdi, [rdx + r11*8]
    cmp     rsi, rdi
    jle     .no_right
    mov     r9d, r11d
.no_right:
    mov     rsi, [rdx + r8*8]
    mov     rdi, [rdx + r9*8]
    cmp     rsi, rdi
    jle     .done
    mov     [rdx + r8*8], rdi
    mov     [rdx + r9*8], rsi
    mov     r8d, r9d
    jmp     .down
.done:
    ret

global minTime
minTime:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12d, edi               ; n
    mov     r13, rsi                ; edges
    mov     r14d, edx               ; edgesSize
    mov     [rsp], r8               ; returnSize

    ; head[0..n-1] = -1
    lea     rbx, [rel head]
    mov     rdi, rbx
    mov     ecx, r12d
    mov     eax, -1
    rep stosd

    ; 建邻接表
    xor     ebp, ebp
.build:
    cmp     ebp, r14d
    jge     .built
    mov     rax, [r13 + rbp*8]
    mov     ecx, [rax]              ; u
    mov     edx, [rax + 4]          ; v
    mov     esi, [rax + 8]          ; start
    mov     edi, [rax + 12]         ; end

    lea     r8, [rel dest]
    mov     [r8 + rbp*4], edx
    lea     r8, [rel tstart]
    mov     [r8 + rbp*4], esi
    lea     r8, [rel tend]
    mov     [r8 + rbp*4], edi
    lea     r8, [rel enxt]
    mov     eax, [rbx + rcx*4]
    mov     [r8 + rbp*4], eax
    mov     [rbx + rcx*4], ebp
    inc     ebp
    jmp     .build
.built:

    ; dist[] = INF, dist[0] = 0
    lea     rdi, [rel dist]
    mov     rax, 0x7fffffffffffffff
    mov     ecx, r12d
    rep stosq
    lea     rdx, [rel dist]
    mov     qword [rdx], 0

    mov     dword [rel hsize], 0
    xor     eax, eax
    call    heap_push

.outer:
    mov     eax, [rel hsize]
    test    eax, eax
    jz      .unreach
    call    heap_pop
    mov     ecx, eax
    and     ecx, 131071             ; u
    shr     rax, 17                 ; d
    mov     ebp, ecx
    mov     r15, rax

    lea     rdx, [rel dist]
    cmp     r15, [rdx + rbp*8]
    jne     .outer                  ; 过期条目

    lea     eax, [r12 - 1]
    cmp     ebp, eax
    je      .found

    mov     ecx, [rbx + rbp*4]      ; 第一条出边
.edge:
    cmp     ecx, -1
    je      .outer

    lea     r8, [rel dest]
    mov     r9d, [r8 + rcx*4]       ; v
    lea     r8, [rel tstart]
    mov     eax, [r8 + rcx*4]       ; start
    lea     r8, [rel tend]
    mov     edi, [r8 + rcx*4]       ; end

    ; depart = max(d, start)
    mov     rsi, r15
    movsxd  r8, eax
    cmp     rsi, r8
    jge     .dep_ok
    mov     rsi, r8
.dep_ok:
    movsxd  r8, edi
    cmp     rsi, r8
    jg      .edge_next
    inc     rsi                     ; nd = depart + 1

    lea     r8, [rel dist]
    mov     r10, [r8 + r9*8]
    cmp     rsi, r10
    jge     .edge_next
    mov     [r8 + r9*8], rsi

    mov     rax, rsi
    shl     rax, 17
    movsxd  r9, r9d
    add     rax, r9
    mov     [rsp + 8], ecx
    call    heap_push
    mov     ecx, [rsp + 8]

.edge_next:
    lea     r8, [rel enxt]
    mov     ecx, [r8 + rcx*4]
    jmp     .edge

.found:
    lea     rdx, [rel dist]
    mov     rax, [rdx + rbp*8]
    lea     r8, [rel out]
    mov     [r8], eax
    mov     rdx, [rsp]
    mov     dword [rdx], 1
    mov     rax, r8
    jmp     .ret

.unreach:
    lea     r8, [rel out]
    mov     dword [r8], -1
    mov     rdx, [rsp]
    mov     dword [rdx], 1
    mov     rax, r8

.ret:
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits

