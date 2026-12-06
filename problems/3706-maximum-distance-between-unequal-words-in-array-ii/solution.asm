; LeetCode 3706. Maximum Distance Between Unequal Words in Array II
; int maxDistanceBetweenUnequalWords(char **words, int n)
; 只需考虑两种极端：与首词不同的最右下标、与末词不同的最左下标，取二者距离的最大值。
;
; System V AMD64 ABI

default rel

section .text
; rdi, rsi -> eax（0 表示相等）
uw_strcmp:
    xor     ecx, ecx
.cmp:
    mov     al, byte [rdi + rcx]
    mov     dl, byte [rsi + rcx]
    cmp     al, dl
    jne     .diff
    test    al, al
    jz      .same
    inc     ecx
    jmp     .cmp
.diff:
    movzx   eax, al
    movzx   edx, dl
    sub     eax, edx
    ret
.same:
    xor     eax, eax
    ret

global maxDistanceBetweenUnequalWords
maxDistanceBetweenUnequalWords:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    mov     rbx, rdi
    mov     ebp, esi
    sub     rsp, 16
    mov     ecx, ebp
    dec     ecx
    mov     r14, [rbx + rcx * 8]
    mov     r12d, -1
.last_scan:
    cmp     ecx, 0
    jl      .last_done
    mov     rdi, [rbx]
    mov     rsi, [rbx + rcx * 8]
    mov     [rsp], ecx
    call    uw_strcmp
    mov     ecx, [rsp]
    test    eax, eax
    jnz     .last_hit
    dec     ecx
    jmp     .last_scan
.last_hit:
    mov     r12d, ecx
.last_done:
    mov     r13d, -1
    xor     ecx, ecx
.first_scan:
    cmp     ecx, ebp
    jge     .first_done
    mov     rdi, [rbx + rcx * 8]
    mov     rsi, r14
    mov     [rsp], ecx
    call    uw_strcmp
    mov     ecx, [rsp]
    test    eax, eax
    jnz     .first_hit
    inc     ecx
    jmp     .first_scan
.first_hit:
    mov     r13d, ecx
.first_done:
    xor     eax, eax
    cmp     r12d, 0
    jl      .check_first
    mov     eax, r12d
    inc     eax
.check_first:
    cmp     r13d, 0
    jl      .ret
    mov     ecx, ebp
    sub     ecx, r13d
    cmp     ecx, eax
    jle     .ret
    mov     eax, ecx
.ret:
    add     rsp, 16
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
