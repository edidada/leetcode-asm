; LeetCode 386. Lexicographical Numbers
; int *lexicalOrder(int n, int *returnSize)
; 前缀树先序遍历。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

section .bss
align 4
lo_res:
    resd 5005

section .text
global lexicalOrder
lexicalOrder:
    push    rbx
    push    r12
    push    r14
    mov     r12, rsi            ; returnSize
    mov     ebx, edi            ; n
    mov     dword [r12], 0
    mov     r14d, 1
.top:
    cmp     r14d, ebx
    jg      .fin
    mov     edi, r14d
    mov     esi, ebx
    mov     rdx, r12
    call    lex_dfs
    inc     r14d
    cmp     r14d, 9
    jle     .top
.fin:
    lea     rax, [rel lo_res]
    pop     r14
    pop     r12
    pop     rbx
    ret

lex_dfs:
    push    rbx
    push    rbp
    push    r12
    push    r13
    mov     ebx, edi            ; k
    mov     ebp, esi            ; n
    mov     r12, rdx            ; cnt
    mov     eax, dword [r12]
    lea     r10, [rel lo_res]
    mov     dword [r10 + rax*4], ebx
    inc     eax
    mov     dword [r12], eax
    mov     r13d, 0             ; 拼在末尾的数字（从 0 开始，包含 k*10）
.child:
    mov     edi, ebx
    imul    edi, 10
    add     edi, r13d
    cmp     edi, ebp
    jg      .done
    mov     esi, ebp
    mov     rdx, r12
    call    lex_dfs
    inc     r13d
    cmp     r13d, 9
    jle     .child
.done:
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
