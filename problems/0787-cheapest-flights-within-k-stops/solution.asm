; LeetCode 787. Cheapest Flights Within K Stops
; int findCheapestPrice(int n, int** flights, int flightsSize, int* flightsColSize,
;                       int src, int dst, int k)
;
; Bellman-Ford：每轮用上一轮的 dist 做松弛，最多 k+1 轮（中转 k 次即 k+1 条边）。

%define INF 100000000

section .bss
align 4
d0: resd 128
d1: resd 128

section .text
global findCheapestPrice
findCheapestPrice:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12d, edi          ; n
    mov     rbx, rsi           ; flights
    mov     r13d, edx          ; flightsSize
    mov     r14d, r8d          ; src
    mov     r15d, r9d          ; dst
    mov     ebp, [rsp + 8 + 48 + 8]  ; k（第 7 个参数）

    lea     rdi, [rel d0]
    mov     ecx, r12d
    mov     eax, INF
.clr0:
    mov     [rdi], eax
    add     rdi, 4
    dec     ecx
    jnz     .clr0
    lea     rdi, [rel d0]
    movsxd  rax, r14d
    mov     dword [rdi + rax*4], 0

    xor     r10d, r10d         ; 轮次
.iter:
    cmp     r10d, ebp
    jg      .done
    ; 复制 d0 -> d1
    lea     rsi, [rel d0]
    lea     rdi, [rel d1]
    mov     ecx, r12d
.cp:
    mov     eax, [rsi]
    mov     [rdi], eax
    add     rsi, 4
    add     rdi, 4
    dec     ecx
    jnz     .cp

    ; 松弛所有边
    xor     ecx, ecx
.relax:
    cmp     ecx, r13d
    jge     .relax_done
    movsxd  rax, ecx
    mov     rsi, [rbx + rax*8]      ; flights[i]
    movsxd  rdx, dword [rsi]        ; u
    movsxd  rdi, dword [rsi + 4]    ; v
    mov     r8d, [rsi + 8]          ; w
    lea     rsi, [rel d0]
    mov     eax, [rsi + rdx*4]
    cmp     eax, INF
    je      .next
    add     eax, r8d
    lea     rsi, [rel d1]
    cmp     eax, [rsi + rdi*4]
    jge     .next
    mov     [rsi + rdi*4], eax
.next:
    inc     ecx
    jmp     .relax

.relax_done:
    ; 交换：把 d1 拷回 d0
    lea     rsi, [rel d1]
    lea     rdi, [rel d0]
    mov     ecx, r12d
.cpb:
    mov     eax, [rsi]
    mov     [rdi], eax
    add     rsi, 4
    add     rdi, 4
    dec     ecx
    jnz     .cpb
    inc     r10d
    jmp     .iter

.done:
    lea     rsi, [rel d0]
    movsxd  rax, r15d
    mov     eax, [rsi + rax*4]
    cmp     eax, INF
    jl      .out
    mov     eax, -1
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits