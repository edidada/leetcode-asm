; LeetCode 3628. Maximum Number of Subsequences After One Inserting
; long long numOfSubsequences(char *s)
; 统计原串中 "LCT" 子序列个数 base，再计算插入一个字符能带来的最大增量：
;   插入 'L'：增量 = 后缀中的 "CT" 子序列数，最大为全串 "CT" 数；
;   插入 'C'：增量 = 某位置左侧 L 数 * 右侧 T 数，扫描取最大；
;   插入 'T'：增量 = 前缀中的 "LC" 子序列数，最大为全串 "LC" 数。
; 答案为 base + max(三种增量)。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global numOfSubsequences
numOfSubsequences:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    ; 求长度
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     ebp, ecx                ; n

    ; base = #"LCT"，同时得到 #"LC"
    xor     ecx, ecx
    xor     r8, r8                  ; l
    xor     r9, r9                  ; lc
    xor     r12, r12                ; base
.base:
    cmp     ecx, ebp
    jge     .base_done
    mov     al, [rdi + rcx]
    cmp     al, 'L'
    je      .b_l
    cmp     al, 'C'
    je      .b_c
    cmp     al, 'T'
    je      .b_t
    jmp     .b_next
.b_l:
    inc     r8
    jmp     .b_next
.b_c:
    add     r9, r8
    jmp     .b_next
.b_t:
    add     r12, r9
.b_next:
    inc     ecx
    jmp     .base
.base_done:
    mov     r13, r9                 ; #"LC"

    ; #"CT" 与 T 的总数
    xor     ecx, ecx
    xor     r8, r8                  ; c
    xor     r14, r14                ; #"CT"
    xor     rbx, rbx                ; total T
.ct:
    cmp     ecx, ebp
    jge     .ct_done
    mov     al, [rdi + rcx]
    cmp     al, 'C'
    je      .ct_c
    cmp     al, 'T'
    je      .ct_t
    jmp     .ct_next
.ct_c:
    inc     r8
    jmp     .ct_next
.ct_t:
    add     r14, r8
    inc     rbx
.ct_next:
    inc     ecx
    jmp     .ct
.ct_done:

    ; 插入 'C' 的最大增量：max(leftL * rightT)
    xor     ecx, ecx
    xor     r8, r8                  ; left L
    mov     r9, rbx                 ; right T
    xor     r15, r15                ; best
.pos:
    cmp     ecx, ebp
    jg      .pos_done
    mov     rax, r8
    imul    rax, r9
    cmp     rax, r15
    jle     .pos_keep
    mov     r15, rax
.pos_keep:
    cmp     ecx, ebp
    jge     .pos_next
    mov     al, [rdi + rcx]
    cmp     al, 'L'
    jne     .pos_t
    inc     r8
.pos_t:
    cmp     al, 'T'
    jne     .pos_next
    dec     r9
.pos_next:
    inc     ecx
    jmp     .pos
.pos_done:

    ; maxgain = max(best, #LC, #CT)
    cmp     r13, r15
    jle     .no_lc
    mov     r15, r13
.no_lc:
    cmp     r14, r15
    jle     .fin
    mov     r15, r14
.fin:
    mov     rax, r12
    add     rax, r15

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
