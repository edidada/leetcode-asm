; 133. Clone Graph
; struct GraphNode *cloneGraph(struct GraphNode *s)
; BFS 复制：map[val] 记录已创建的副本（val <= 100），队列按原图节点遍历，
; 每弹出一个节点就先补齐它所有邻居的副本，再用 map 组装副本的 neighbors 数组。
section .text
global cloneGraph

extern calloc
extern malloc
extern memset

cloneGraph:
    push rbp
    mov rbp, rsp
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24

    mov r15, rdi                 ; s
    test r15, r15
    jz .null

    lea rdi, [rel map133]
    xor esi, esi
    mov edx, 101 * 8
    call memset wrt ..plt

    mov edi, 1
    mov esi, 16
    call calloc wrt ..plt         ; 根副本
    mov rbx, rax
    mov ecx, [r15]
    mov [rbx], ecx
    lea r12, [rel map133]
    mov [r12 + rcx * 8], rbx

    lea rax, [rel q133]
    mov [rax], r15
    mov dword [rsp + 0], 0        ; head
    mov dword [rsp + 4], 1        ; tail

.pop:
    mov eax, [rsp + 0]
    cmp eax, [rsp + 4]
    jge .done_bfs
    lea rdx, [rel q133]
    mov r13, [rdx + rax * 8]      ; 原图节点
    inc eax
    mov [rsp + 0], eax
    mov ecx, [r13]
    mov r14, [r12 + rcx * 8]      ; 对应副本

    xor ebx, ebx                  ; 邻居下标
.nei_loop:
    mov esi, [r13 + 4]
    cmp ebx, esi
    jge .build_neighbors
    mov rax, [r13 + 8]
    mov r9, [rax + rbx * 8]       ; 邻居原节点
    mov ecx, [r9]
    lea rax, [rel map133]
    cmp qword [rax + rcx * 8], 0
    jne .nei_next
    mov [rsp + 8], r9
    mov edi, 1
    mov esi, 16
    call calloc wrt ..plt
    mov r9, [rsp + 8]
    mov ecx, [r9]
    mov [rax], ecx                ; 副本 val
    lea rdx, [rel map133]
    mov [rdx + rcx * 8], rax      ; 记入 map
    mov edx, [rsp + 4]
    lea r10, [rel q133]
    mov [r10 + rdx * 8], r9       ; 入队
    inc edx
    mov [rsp + 4], edx
.nei_next:
    inc ebx
    jmp .nei_loop

.build_neighbors:
    mov esi, [r13 + 4]
    test esi, esi
    jz .nei_next_all
    mov [rsp + 8], esi
    mov edi, esi
    shl edi, 3
    call malloc wrt ..plt
    mov [r14 + 8], rax            ; 副本 neighbors
    mov r10, rax
    xor ebx, ebx
.fill:
    mov esi, [rsp + 8]
    cmp ebx, esi
    jge .nei_next_all
    mov rax, [r13 + 8]
    mov rcx, [rax + rbx * 8]
    mov edx, [rcx]
    lea rax, [rel map133]
    mov rax, [rax + rdx * 8]
    mov [r10 + rbx * 8], rax
    inc ebx
    jmp .fill
.nei_next_all:
    mov esi, [r13 + 4]
    mov [r14 + 4], esi            ; 副本 numNeighbors
    jmp .pop

.done_bfs:
    mov ecx, [r15]
    lea rax, [rel map133]
    mov rax, [rax + rcx * 8]
    jmp .out
.null:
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
map133: resq 101
q133:   resq 101

section .note.GNU-stack noalloc noexec nowrite progbits
