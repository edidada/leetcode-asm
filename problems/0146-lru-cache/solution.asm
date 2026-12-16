; 146. LRU Cache
; 结构体：{ int *key; int *val; int *prev; int *next; int *map; int cap; int used; }
;   key 0、val 8、prev 16、next 24、map 32、cap 40、used 44
; 节点 0 为哨兵：next[0] 为最近使用（队首），prev[0] 为最久未用（队尾）。
; map[key] 给出节点下标（key ∈ [0, 10000]，初值 -1 表示不存在）。
section .text
global lruCacheCreate
global lruCacheGet
global lruCachePut

extern calloc
extern malloc
extern memset

; 内部：把节点 esi 挂到队首。rdi = obj
lru_attach:
    mov rax, [rdi + 24]          ; next
    mov rcx, [rdi + 16]          ; prev
    mov edx, [rax]               ; 原队首
    mov [rax + rsi * 4], edx     ; next[node] = 原队首
    mov [rcx + rdx * 4], esi     ; prev[原队首] = node
    mov dword [rcx + rsi * 4], 0 ; prev[node] = 哨兵
    mov [rax], esi               ; next[0] = node
    ret

; 内部：摘除节点 esi。rdi = obj
lru_detach:
    mov rax, [rdi + 16]          ; prev
    mov rcx, [rdi + 24]          ; next
    mov edx, [rax + rsi * 4]     ; p
    mov r8d, [rcx + rsi * 4]     ; n
    mov [rcx + rdx * 4], r8d     ; next[p] = n
    mov [rax + r8 * 4], edx      ; prev[n] = p
    ret

; LRUCache *lruCacheCreate(int capacity)
lruCacheCreate:
    push rbx
    push r12
    sub rsp, 8
    mov r12d, edi                ; capacity
    mov edi, 1
    mov esi, 48
    call calloc wrt ..plt
    mov rbx, rax
    mov [rbx + 40], r12d
    lea edi, [r12d + 1]
    shl edi, 2                   ; (cap + 1) * 4 字节
    mov r12d, edi                ; 保存字节数
    call malloc wrt ..plt
    mov [rbx], rax
    mov edi, r12d
    call malloc wrt ..plt
    mov [rbx + 8], rax
    mov edi, r12d
    call malloc wrt ..plt
    mov [rbx + 16], rax
    mov edi, r12d
    call malloc wrt ..plt
    mov [rbx + 24], rax
    mov edi, 40004               ; 10001 个 int
    call malloc wrt ..plt
    mov [rbx + 32], rax
    mov rdi, rax
    mov esi, 255
    mov edx, 40004
    call memset wrt ..plt
    mov rax, rbx
    add rsp, 8
    pop r12
    pop rbx
    ret

; int lruCacheGet(LRUCache *obj, int key)
lruCacheGet:
    mov rax, [rdi + 32]          ; map
    mov edx, [rax + rsi * 4]     ; node
    cmp edx, -1
    je .none
    push rbx
    push r12
    sub rsp, 8
    mov rbx, rdi
    mov r12d, edx
    mov esi, edx
    call lru_detach
    mov rdi, rbx
    mov esi, r12d
    call lru_attach
    mov rax, [rbx + 8]
    mov eax, [rax + r12 * 4]
    add rsp, 8
    pop r12
    pop rbx
    ret
.none:
    mov eax, -1
    ret

; void lruCachePut(LRUCache *obj, int key, int value)
lruCachePut:
    push rbx
    push r12
    push r13
    push r14
    sub rsp, 8
    mov rbx, rdi
    mov r12d, esi                ; key
    mov r13d, edx                ; value
    mov rax, [rbx + 32]          ; map
    mov ecx, [rax + r12 * 4]     ; node
    cmp ecx, -1
    je .new
    ; 已存在：更新值并移到队首
    mov r14d, ecx
    mov rdx, [rbx + 8]
    mov [rdx + r14 * 4], r13d
    mov rdi, rbx
    mov esi, r14d
    call lru_detach
    mov rdi, rbx
    mov esi, r14d
    call lru_attach
    jmp .done
.new:
    mov eax, [rbx + 44]          ; used
    cmp eax, [rbx + 40]
    jl .alloc
    ; 容量已满：淘汰队尾 prev[0]
    mov rdx, [rbx + 16]
    mov r14d, [rdx]              ; tail
    mov r8, [rbx]                ; key
    mov r9d, [r8 + r14 * 4]      ; 被淘汰的 key
    mov rax, [rbx + 32]
    mov dword [rax + r9 * 4], -1
    mov rdi, rbx
    mov esi, r14d
    call lru_detach
    jmp .fill
.alloc:
    inc dword [rbx + 44]
    mov r14d, [rbx + 44]
.fill:
    mov r8, [rbx]                ; key
    mov [r8 + r14 * 4], r12d
    mov r8, [rbx + 8]            ; val
    mov [r8 + r14 * 4], r13d
    mov rax, [rbx + 32]          ; map
    mov [rax + r12 * 4], r14d
    mov rdi, rbx
    mov esi, r14d
    call lru_attach
.done:
    add rsp, 8
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits