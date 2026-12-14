; 815. Bus Routes
; int numBusesToDestination(int **routes, int routesSize, int *routesColSize, int source, int target)
; 以「线路」为节点做 BFS：某条线路包含当前站点即可换乘，换乘次数即到该线路的层数。
section .text
global numBusesToDestination

numBusesToDestination:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24
    mov r15, rdi                 ; routes
    mov r14d, esi                ; 线路数
    mov rbx, rdx                 ; routesColSize
    mov r13d, ecx                ; source
    mov r12d, r8d                ; target
    mov dword [rsp + 0], 0       ; head
    mov dword [rsp + 4], 0       ; tail

    cmp r13d, r12d
    je .zero

    lea rdi, [rel dist815]
    xor ecx, ecx
.init:
    cmp ecx, r14d
    jge .init_done
    mov dword [rdi + rcx * 4], -1
    inc ecx
    jmp .init
.init_done:

    xor r11d, r11d               ; 线路下标
.seed:
    cmp r11d, r14d
    jge .bfs_start
    mov rax, [r15 + r11 * 8]
    mov r8d, [rbx + r11 * 4]
    xor ecx, ecx
.seed_scan:
    cmp ecx, r8d
    jge .seed_next
    cmp [rax + rcx * 4], r13d
    je .seed_hit
    inc ecx
    jmp .seed_scan
.seed_hit:
    mov dword [rdi + r11 * 4], 1
    mov eax, [rsp + 4]
    lea rdx, [rel queue815]
    mov [rdx + rax * 4], r11d
    inc eax
    mov [rsp + 4], eax
.seed_next:
    inc r11d
    jmp .seed

.bfs_start:
    lea rdx, [rel queue815]
.pop:
    mov eax, [rsp + 0]
    cmp eax, [rsp + 4]
    jge .not_found
    mov r10d, [rdx + rax * 4]    ; 当前线路
    inc eax
    mov [rsp + 0], eax
    mov eax, [rdi + r10 * 4]     ; 当前层数
    mov [rsp + 8], eax

    mov esi, [rbx + r10 * 4]     ; 该线路站数
    mov rax, [r15 + r10 * 8]     ; 该线路站点数组
    mov [rsp + 16], rax          ; 站点数组
    xor r9d, r9d                 ; 站内下标
.stop_loop:
    cmp r9d, esi
    jge .pop
    mov rax, [rsp + 16]
    mov ecx, [rax + r9 * 4]      ; 站点编号
    cmp ecx, r12d
    je .found
    xor r11d, r11d               ; 其他线路
.other:
    cmp r11d, r14d
    jge .next_stop
    cmp dword [rdi + r11 * 4], -1
    jne .other_next
    mov rax, [r15 + r11 * 8]
    mov r8d, [rbx + r11 * 4]
    xor esi, esi
.other_scan:
    cmp esi, r8d
    jge .other_next
    cmp [rax + rsi * 4], ecx
    je .link
    inc esi
    jmp .other_scan
.link:
    mov eax, [rsp + 8]
    inc eax
    mov [rdi + r11 * 4], eax     ; dist[r2] = dist[r] + 1
    mov r8d, [rsp + 4]
    mov [rdx + r8 * 4], r11d
    inc r8d
    mov [rsp + 4], r8d
    mov esi, [rbx + r10 * 4]     ; 恢复外层站数（esi 被内层用掉）
.other_next:
    inc r11d
    jmp .other
.next_stop:
    mov esi, [rbx + r10 * 4]
    inc r9d
    jmp .stop_loop

.found:
    mov eax, [rsp + 8]
    jmp .out
.not_found:
    mov eax, -1
    jmp .out
.zero:
    xor eax, eax
.out:
    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

section .bss
dist815: resd 505
queue815: resd 505

section .note.GNU-stack noalloc noexec nowrite progbits
