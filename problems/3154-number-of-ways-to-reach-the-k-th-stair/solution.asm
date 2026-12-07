; LeetCode 3154. Find Number of Ways to Reach the K-th Stair
; int waysToReachStair(int k)
; 从 1 号台阶出发。向上跳的大小依次为 2^0, 2^1, ...；向下只能走一格，
; 且不能连续向下。状态 (jump 编号, 已向下次数, 上一步是否向下) 唯一确定
; 当前位置 2^jump - down，因此可以记忆化搜索，避免重复枚举。
;
; System V AMD64 ABI: edi = k, 返回值 eax

default rel

section .bss
align 8
stair_memo:
    resq 2112
stair_seen:
    resb 2112

section .text
global waysToReachStair
waysToReachStair:
    push    rbx
    mov     ebx, edi                ; k
    lea     r8, [rel stair_seen]
    xor     eax, eax
.clr:
    cmp     eax, 2112
    jge     .go
    mov     byte [r8 + rax], 0
    inc     eax
    jmp     .clr
.go:
    xor     edi, edi                ; jump = 0
    xor     esi, esi                ; down = 0
    xor     edx, edx                ; lastDown = 0
    call    stair_dfs
    pop     rbx
    ret

; edi = jump 编号, esi = 已向下次数, edx = 上一步是否向下, ebx = k
; 位置 = 2^jump - down
stair_dfs:
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx
    mov     ecx, r12d
    mov     rax, 1
    shl     rax, cl
    sub     rax, r13                ; pos = 2^jump - down
    mov     r15, rax
    lea     rdx, [rbx + 1]
    cmp     r15, rdx
    jg      .zero                   ; 超过 k+1 后无法返回
    ; 记忆化索引 = (jump*33 + down)*2 + lastDown
    mov     eax, r12d
    imul    eax, eax, 66
    lea     eax, [rax + r13*2]
    add     eax, r14d
    lea     r8, [rel stair_seen]
    cmp     byte [r8 + rax], 0
    jne     .cached
    xor     ebp, ebp                ; ans = 0
    cmp     r15, rbx
    jne     .no_hit
    mov     ebp, 1                  ; 当前位置就是 k
.no_hit:
    test    r14d, r14d
    jnz     .no_down
    test    r15, r15
    jle     .no_down
    mov     edi, r12d
    lea     esi, [r13 + 1]
    mov     edx, 1
    call    stair_dfs
    add     ebp, eax
.no_down:
    lea     edi, [r12 + 1]
    mov     esi, r13d
    xor     edx, edx
    call    stair_dfs
    add     ebp, eax
    ; 写入记忆表
    mov     eax, r12d
    imul    eax, eax, 66
    lea     eax, [rax + r13*2]
    add     eax, r14d
    lea     r8, [rel stair_seen]
    mov     byte [r8 + rax], 1
    lea     r9, [rel stair_memo]
    mov     qword [r9 + rax*8], rbp
    mov     eax, ebp
    jmp     .finish
.cached:
    lea     r9, [rel stair_memo]
    mov     rax, qword [r9 + rax*8]
    jmp     .finish
.zero:
    xor     eax, eax
.finish:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
