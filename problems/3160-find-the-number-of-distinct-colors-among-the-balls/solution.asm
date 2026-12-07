; LeetCode 3160. Find the Number of Distinct Colors Among the Balls
; int *queryResults(int limit, int **queries, int queriesSize,
;                   int *queriesColSize, int *returnSize)
; 用两个开放寻址哈希表分别维护 ball -> color 和 color -> 出现次数。
; 每次查询更新球颜色：旧的颜色的计数减一（减到 0 则不同颜色数减一），
; 新颜色计数加一（从 0 变 1 则不同颜色数加一）。
;
; System V AMD64 ABI: edi = limit, rsi = queries, edx = queriesSize,
;                      rcx = queriesColSize, r8 = returnSize

default rel

%define HASH_SIZE 262144

section .bss
align 4
cq_ball_key:
    resd HASH_SIZE
cq_ball_val:
    resd HASH_SIZE
cq_col_key:
    resd HASH_SIZE
cq_col_val:
    resd HASH_SIZE
cq_res:
    resd 100005

section .text
global queryResults
queryResults:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    push    r8                     ; returnSize
    mov     r10, rsi               ; queries
    mov     r11d, edx              ; queriesSize
    mov     edi, 0x9E3779B1        ; 哈希乘数
    lea     r12, [rel cq_ball_key]
    lea     r13, [rel cq_ball_val]
    lea     r14, [rel cq_col_key]
    lea     r15, [rel cq_col_val]
    lea     rbx, [rel cq_res]
    xor     eax, eax
.clr:
    cmp     eax, HASH_SIZE
    jge     .clr_done
    mov     dword [r12 + rax*4], -1
    mov     dword [r14 + rax*4], -1
    inc     eax
    jmp     .clr
.clr_done:
    xor     ebp, ebp               ; 不同颜色数
    xor     r8d, r8d               ; 查询下标
.ql:
    cmp     r8d, r11d
    jge     .done
    mov     rsi, qword [r10 + r8*8]
    mov     edx, dword [rsi]       ; ball
    mov     ecx, dword [rsi + 4]   ; color
    ; 查找 ball 的槽位
    mov     eax, edx
    imul    eax, edi
    and     eax, HASH_SIZE - 1
.pb:
    mov     esi, dword [r12 + rax*4]
    cmp     esi, -1
    je      .ball_new
    cmp     esi, edx
    je      .ball_found
    inc     eax
    and     eax, HASH_SIZE - 1
    jmp     .pb
.ball_found:
    mov     esi, dword [r13 + rax*4]   ; 旧颜色
    mov     dword [r13 + rax*4], ecx   ; 更新为新颜色
    mov     r9d, ecx                   ; 保存新颜色
    ; 旧颜色计数减一
    mov     eax, esi
    imul    eax, edi
    and     eax, HASH_SIZE - 1
.pd:
    cmp     dword [r14 + rax*4], esi
    je      .dfound
    inc     eax
    and     eax, HASH_SIZE - 1
    jmp     .pd
.dfound:
    dec     dword [r15 + rax*4]
    jnz     .inc_new
    dec     ebp
    jmp     .inc_new
.ball_new:
    mov     dword [r12 + rax*4], edx
    mov     dword [r13 + rax*4], ecx
    mov     r9d, ecx
.inc_new:
    ; 新颜色计数加一
    mov     eax, r9d
    imul    eax, edi
    and     eax, HASH_SIZE - 1
.pi:
    mov     esi, dword [r14 + rax*4]
    cmp     esi, -1
    je      .inew
    cmp     esi, r9d
    je      .ifound
    inc     eax
    and     eax, HASH_SIZE - 1
    jmp     .pi
.inew:
    mov     dword [r14 + rax*4], r9d
    mov     dword [r15 + rax*4], 1
    inc     ebp
    jmp     .store
.ifound:
    cmp     dword [r15 + rax*4], 0
    jne     .if_inc
    mov     dword [r15 + rax*4], 1
    inc     ebp                     ; 该颜色从“未使用”变为使用
    jmp     .store
.if_inc:
    inc     dword [r15 + rax*4]
.store:
    mov     dword [rbx + r8*4], ebp
    inc     r8d
    jmp     .ql
.done:
    pop     r8
    mov     dword [r8], r11d
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
