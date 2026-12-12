; LeetCode 17. Letter Combinations of a Phone Number
; char **letterCombinations(char *digits, int *returnSize)
;
; 回溯：第 depth 位取 digits[depth] 对应的字母表，走到 n 位就 malloc 出字符串。
; 字母表按 4 字节对齐存（2..9 → abc/def/ghi/jkl/mno/pqrs/tuv/wxyz）。
;
; System V AMD64 ABI: rdi = digits, rsi = returnSize

default rel

extern malloc

section .rodata
lc_map: db 97,98,99,0,  100,101,102,0, 103,104,105,0, 106,107,108,0
        db 109,110,111,0, 112,113,114,115, 116,117,118,0, 119,120,121,122
lc_len: db 3,3,3,3,3,4,3,4

section .bss
align 8
lc_digits: resq 1
lc_n:      resd 1
lc_cnt:    resd 1
lc_path:   resb 16
lc_out:    resq 512

section .text

; lc_rec(edi = depth)
lc_rec:
    push    rbx
    push    r12
    push    r13
    push    r14
    sub     rsp, 8

    mov     r12d, edi               ; depth
    cmp     r12d, [rel lc_n]
    jne     .recurse

    mov     edi, r12d
    inc     edi
    call    malloc wrt ..plt
    mov     rsi, rax
    lea     rbx, [rel lc_path]
    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .cp_done
    movzx   edx, byte [rbx + rcx]
    mov     byte [rsi + rcx], dl
    inc     ecx
    jmp     .cp
.cp_done:
    mov     byte [rsi + rcx], 0
    lea     rdx, [rel lc_out]
    mov     ecx, [rel lc_cnt]
    mov     [rdx + rcx*8], rsi
    inc     ecx
    mov     [rel lc_cnt], ecx
    jmp     .done

.recurse:
    mov     rax, [rel lc_digits]
    movsxd  rcx, r12d
    movzx   ebx, byte [rax + rcx]
    sub     ebx, 50                 ; '0' → 2..9 → 0..7
    lea     rdx, [rel lc_len]
    movzx   r13d, byte [rdx + rbx]
    xor     r14d, r14d              ; j
.j_loop:
    cmp     r14d, r13d
    jge     .done
    mov     eax, ebx
    shl     eax, 2
    add     eax, r14d
    movsxd  rax, eax
    lea     rdx, [rel lc_map]
    movzx   edx, byte [rdx + rax]
    lea     rax, [rel lc_path]
    movsxd  rcx, r12d
    mov     byte [rax + rcx], dl
    mov     edi, r12d
    inc     edi
    call    lc_rec
    inc     r14d
    jmp     .j_loop

.done:
    add     rsp, 8
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global letterCombinations
letterCombinations:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     r12, rsi                ; returnSize
    mov     [rel lc_digits], rdi
    mov     dword [rel lc_cnt], 0

    mov     rbx, rdi
    xor     ecx, ecx
.len:
    cmp     byte [rbx + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     [rel lc_n], ecx

    test    ecx, ecx
    jz      .empty
    xor     edi, edi
    call    lc_rec
.empty:
    mov     eax, [rel lc_cnt]
    mov     [r12], eax
    lea     rax, [rel lc_out]

    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits



