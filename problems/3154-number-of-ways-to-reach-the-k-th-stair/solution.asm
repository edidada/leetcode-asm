; LeetCode 3154. Find Number of Ways to Reach the K-th Stair
; int waysToReachStair(int k)
; 从 1 号台阶出发。向上跳的大小依次为 2^0, 2^1, ...；向下只能走一格，
; 且不能连续向下。DFS 搜索所有操作序列，位置超过 k+1 后不可能再回到 k，剪枝。
;
; System V AMD64 ABI: edi = k, 返回值 eax

default rel

section .text
global waysToReachStair
waysToReachStair:
    push    rbx
    mov     ebx, edi                ; k
    mov     edi, 1
    xor     esi, esi                ; lastDown = 0
    xor     edx, edx                ; jump = 0
    call    stair_dfs
    pop     rbx
    ret

; edi = 当前位置, esi = 上一步是否向下, edx = jump 编号, ebx = k
stair_dfs:
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx
    xor     ebp, ebp                ; ans = 0
    lea     eax, [rbx + 1]
    cmp     r12d, eax
    jg      .finish                 ; 超过 k+1，无法返回
    cmp     r12d, ebx
    jne     .no_hit
    mov     ebp, 1                  ; 当前位置就是 k
.no_hit:
    test    r13d, r13d
    jnz     .no_down
    test    r12d, r12d
    jle     .no_down
    lea     edi, [r12 - 1]
    mov     esi, 1
    mov     edx, r14d
    call    stair_dfs
    add     ebp, eax
.no_down:
    mov     ecx, r14d
    mov     rax, 1
    shl     rax, cl                 ; 2^jump
    add     rax, r12
    mov     rdi, rax
    xor     esi, esi
    lea     edx, [r14 + 1]
    call    stair_dfs
    add     ebp, eax
.finish:
    mov     eax, ebp
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
