; LeetCode 3579. Minimum Steps to Convert String with Operations
; int minOperations(char *word1, char *word2)
; 先切分子串，再对每个子串独立计算操作数。calc(l, r, rev) 统计不匹配
; 字符对：若存在反向字符对 (a,b) 与 (b,a)，一次交换可同时修复两个位置。
; 枚举最后一个子串的起点做 DP，并同时考虑整段翻转一次的情况。
;
; System V AMD64 ABI: rdi = word1, rsi = word2

default rel

section .bss
align 4
op_cnt:
    resd 676
op_f:
    resd 101

section .text

; int op_calc(w1, w2, l, r, rev)
; rdi = w1, rsi = w2, edx = l, ecx = r, r8d = rev
op_calc:
    push    rbx
    push    rbp

    lea     rbx, [rel op_cnt]
    xor     eax, eax
.clear:
    mov     dword [rbx + rax*4], 0
    inc     eax
    cmp     eax, 676
    jl      .clear

    mov     ebp, edx                ; l
    mov     r9d, edx                ; i
    xor     r10d, r10d              ; 操作数
.loop:
    cmp     r9d, ecx
    jg      .done

    mov     r11d, r9d               ; j = i
    test    r8d, r8d
    jz      .no_rev
    mov     r11d, ecx
    sub     r11d, r9d
    add     r11d, ebp               ; j = r - (i - l)
.no_rev:
    movzx   eax, byte [rdi + r11]
    sub     eax, 'a'
    movzx   edx, byte [rsi + r9]
    sub     edx, 'a'
    cmp     eax, edx
    je      .next

    mov     r11d, edx
    imul    r11d, 26
    add     r11d, eax               ; cnt[b][a]
    cmp     dword [rbx + r11*4], 0
    jle     .new_pair
    dec     dword [rbx + r11*4]
    jmp     .next
.new_pair:
    imul    eax, eax, 26
    add     eax, edx                ; cnt[a][b]
    inc     dword [rbx + rax*4]
    inc     r10d
.next:
    inc     r9d
    jmp     .loop

.done:
    mov     eax, r10d
    pop     rbp
    pop     rbx
    ret

global minOperations
minOperations:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 16

    mov     r12, rdi                 ; word1
    mov     r13, rsi                 ; word2

    xor     eax, eax
.len:
    cmp     byte [r12 + rax], 0
    je      .len_done
    inc     eax
    jmp     .len
.len_done:
    mov     r14d, eax                ; n

    lea     r15, [rel op_f]
    mov     dword [r15], 0
    mov     ecx, 1
.init:
    cmp     ecx, r14d
    jg      .init_done
    mov     dword [r15 + rcx*4], 0x3fffffff
    inc     ecx
    jmp     .init
.init_done:

    mov     dword [rsp], 1           ; i
.i_loop:
    mov     eax, dword [rsp]
    cmp     eax, r14d
    jg      .done

    mov     dword [rsp + 8], 0x3fffffff ; best
    xor     ebx, ebx                 ; j
.j_loop:
    cmp     ebx, dword [rsp]
    jge     .store

    mov     rdi, r12
    mov     rsi, r13
    mov     edx, ebx
    mov     ecx, dword [rsp]
    dec     ecx
    xor     r8d, r8d
    call    op_calc
    mov     dword [rsp + 4], eax     ; 不翻转

    mov     rdi, r12
    mov     rsi, r13
    mov     edx, ebx
    mov     ecx, dword [rsp]
    dec     ecx
    mov     r8d, 1
    call    op_calc
    inc     eax                      ; 翻转一次本身算一个操作
    cmp     eax, dword [rsp + 4]
    jge     .no_min
    mov     dword [rsp + 4], eax
.no_min:

    mov     eax, dword [rsp + 4]
    lea     rdx, [rel op_f]
    add     eax, dword [rdx + rbx*4]
    cmp     eax, dword [rsp + 8]
    jge     .no_best
    mov     dword [rsp + 8], eax
.no_best:
    inc     ebx
    jmp     .j_loop

.store:
    mov     ecx, dword [rsp]
    lea     rdx, [rel op_f]
    mov     eax, dword [rsp + 8]
    mov     dword [rdx + rcx*4], eax
    inc     dword [rsp]
    jmp     .i_loop

.done:
    mov     ecx, r14d
    lea     rdx, [rel op_f]
    mov     eax, dword [rdx + rcx*4]
    add     rsp, 16
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
