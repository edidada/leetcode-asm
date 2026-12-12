; LeetCode 22. Generate Parentheses
; char **generateParenthesis(int n, int *returnSize)
;
; 回溯：先放 '(' 再放 ')'，深度到 2n 就把路径拷成 malloc 出来的字符串。
; 结果指针数组与列宽数组都用 .bss 静态区（n <= 8 时最多 1430 个结果），
; 只有字符串本身是 malloc 的。
;
; System V AMD64 ABI: edi = n, rsi = returnSize

default rel

extern malloc

section .bss
align 8
gen_n:      resd 1
gen_cnt:    resd 1
gen_path:   resb 32
gen_out:    resq 4096

section .text

; ---------------------------------------------------------------------------
; gen_rec(edi = open, esi = close, edx = depth)
; ---------------------------------------------------------------------------
gen_rec:
    push    rbx
    push    r12
    push    r13

    mov     ebx, edi                ; open
    mov     r12d, esi               ; close
    mov     r13d, edx               ; depth

    mov     eax, [rel gen_n]
    add     eax, eax
    cmp     r13d, eax
    jl      .try_open               ; 还没到 2n

    mov     edi, r13d               ; malloc(depth + 1)
    inc     edi
    call    malloc wrt ..plt
    mov     rsi, rax
    lea     rbx, [rel gen_path]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cp_done
    movzx   edx, byte [rbx + rcx]
    mov     byte [rsi + rcx], dl
    inc     ecx
    jmp     .cp
.cp_done:
    mov     byte [rsi + rcx], 0
    lea     rdx, [rel gen_out]
    mov     ecx, [rel gen_cnt]
    mov     [rdx + rcx*8], rsi
    inc     ecx
    mov     [rel gen_cnt], ecx
    jmp     .done

.try_open:
    cmp     ebx, [rel gen_n]
    jge     .try_close
    lea     rdx, [rel gen_path]
    movsxd  rax, r13d
    mov     byte [rdx + rax], 40        ; '('
    mov     edi, ebx
    inc     edi
    mov     esi, r12d
    mov     edx, r13d
    inc     edx
    call    gen_rec

.try_close:
    cmp     r12d, ebx
    jge     .done
    lea     rdx, [rel gen_path]
    movsxd  rax, r13d
    mov     byte [rdx + rax], 41        ; ')'
    mov     edi, ebx
    mov     esi, r12d
    inc     esi
    mov     edx, r13d
    inc     edx
    call    gen_rec

.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------------------
; generateParenthesis
; ---------------------------------------------------------------------------
global generateParenthesis
generateParenthesis:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     r12, rsi                ; returnSize
    mov     [rel gen_n], edi
    mov     dword [rel gen_cnt], 0

    xor     edi, edi
    xor     esi, esi
    xor     edx, edx
    call    gen_rec

    mov     ecx, [rel gen_cnt]
    mov     [r12], ecx
    lea     rax, [rel gen_out]

    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
