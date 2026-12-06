; LeetCode 1926. Nearest Exit from Entrance in Maze
; int nearestExit(char **maze, int mazeSize, int *mazeColSize,
;                 int *entrance, int entranceSize)
; 从入口做 BFS。队列中保存编码后的格子 (r * cols + c) 与步数，
; 第一次到达边界上的空格即为最近出口（入口本身不算出口）。
;
; System V AMD64 ABI:
;   rdi = maze, esi = mazeSize, rdx = mazeColSize, rcx = entrance, r8d = entranceSize

default rel

section .bss
qpos:    resd 20000
qdist:   resd 20000
visited: resb 20000

section .text
global nearestExit
nearestExit:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; maze
    mov     r12d, esi               ; rows
    mov     r13d, dword [rdx]       ; cols
    mov     r14d, dword [rcx]       ; 入口行
    mov     r15d, dword [rcx + 4]   ; 入口列

    ; 清空 visited[0 .. rows*cols-1]
    mov     eax, r12d
    imul    eax, r13d
    lea     rdi, [rel visited]
    xor     ecx, ecx
.zero_visited:
    cmp     ecx, eax
    jge     .visited_ready
    mov     byte [rdi + rcx], 0
    inc     ecx
    jmp     .zero_visited
.visited_ready:

    mov     eax, r14d
    imul    eax, r13d
    add     eax, r15d               ; pos = r * cols + c

    lea     rdi, [rel qpos]
    mov     dword [rdi], eax
    lea     rdi, [rel qdist]
    mov     dword [rdi], 0
    lea     rdi, [rel visited]
    mov     byte [rdi + rax], 1

    xor     r8d, r8d                ; head
    mov     r9d, 1                  ; tail

.bfs:
    cmp     r8d, r9d
    jge     .no_exit

    lea     rdi, [rel qpos]
    mov     eax, dword [rdi + r8*4]
    lea     rdi, [rel qdist]
    mov     r10d, dword [rdi + r8*4] ; 当前步数
    inc     r8d

    ; 解码 pos -> (r, c)
    xor     edx, edx
    mov     ecx, r13d
    div     ecx
    mov     r11d, eax               ; r
    mov     ebp, edx                ; c

    ; 非入口且位于边界：找到出口
    test    r10d, r10d
    jz      .expand
    test    r11d, r11d
    jz      .found
    mov     eax, r12d
    dec     eax
    cmp     r11d, eax
    je      .found
    test    ebp, ebp
    jz      .found
    mov     eax, r13d
    dec     eax
    cmp     ebp, eax
    je      .found

.expand:
    xor     r15d, r15d              ; 方向下标
.dir_loop:
    cmp     r15d, 4
    jge     .bfs
    lea     rsi, [rel dir_r]
    movsx   eax, byte [rsi + r15]
    add     eax, r11d               ; nr
    lea     rsi, [rel dir_c]
    movsx   edx, byte [rsi + r15]
    add     edx, ebp                ; nc

    test    eax, eax
    js      .next_dir
    cmp     eax, r12d
    jge     .next_dir
    test    edx, edx
    js      .next_dir
    cmp     edx, r13d
    jge     .next_dir

    mov     rcx, qword [rbx + rax*8]
    cmp     byte [rcx + rdx], '.'
    jne     .next_dir

    mov     ecx, eax
    imul    ecx, r13d
    add     ecx, edx                ; 邻居编码
    lea     rdi, [rel visited]
    cmp     byte [rdi + rcx], 0
    jne     .next_dir
    mov     byte [rdi + rcx], 1

    lea     rdi, [rel qpos]
    mov     dword [rdi + r9*4], ecx
    lea     rdi, [rel qdist]
    mov     r14d, r10d
    inc     r14d
    mov     dword [rdi + r9*4], r14d
    inc     r9d

.next_dir:
    inc     r15d
    jmp     .dir_loop

.found:
    mov     eax, r10d
    jmp     .done
.no_exit:
    mov     eax, -1
.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .rodata
dir_r: db -1, 1, 0, 0
dir_c: db 0, 0, -1, 1

section .note.GNU-stack noalloc noexec nowrite progbits
