; LeetCode 3527. Find the Most Common Response
; char *findCommonResponse(char ***responses, int responsesSize, int *responsesColSize, int *returnSize)
; 先按天去重，再用线性表对每个回答累计天数；最后取出现天数最多者，并列时取字典序最小。
;
; System V AMD64 ABI

default rel

section .bss
align 8
rc_cnt:
    resd 128
rc_name:
    resb 128 * 16
rc_distinct:
    resd 1

section .text
; rdi, rsi -> eax 比较结果
rc_strcmp:
    xor     ecx, ecx
.cmp_loop:
    mov     al, byte [rdi + rcx]
    mov     dl, byte [rsi + rcx]
    cmp     al, dl
    jne     .diff
    test    al, al
    jz      .same
    inc     ecx
    jmp     .cmp_loop
.diff:
    movzx   eax, al
    movzx   edx, dl
    sub     eax, edx
    ret
.same:
    xor     eax, eax
    ret

global findCommonResponse
findCommonResponse:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 72
    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx
    mov     r14, rcx
    lea     r15, [rel rc_cnt]
    lea     rax, [rel rc_distinct]
    mov     dword [rax], 0
    xor     ecx, ecx
.zero:
    cmp     ecx, 128
    jge     .day_setup
    mov     dword [r15 + rcx * 4], 0
    inc     ecx
    jmp     .zero
.day_setup:
    xor     ebp, ebp
.day:
    cmp     ebp, r12d
    jge     .pick
    mov     rax, [rbx + rbp * 8]
    mov     [rsp + 24], rax
    mov     dword [rsp], 0
.item:
    mov     r8d, dword [rsp]
    cmp     r8d, dword [r13 + rbp * 4]
    jge     .next_day
    mov     rax, [rsp + 24]
    mov     r9, [rax + r8 * 8]
    mov     [rsp + 8], r9
    mov     dword [rsp + 32], 0
.dup:
    mov     ecx, dword [rsp + 32]
    cmp     ecx, dword [rsp]
    jge     .unique
    mov     rax, [rsp + 24]
    mov     rdi, [rax + rcx * 8]
    mov     rsi, [rsp + 8]
    call    rc_strcmp
    test    eax, eax
    jz      .skip_item
    inc     dword [rsp + 32]
    jmp     .dup
.unique:
    mov     dword [rsp + 48], 0
.find:
    mov     ecx, dword [rsp + 48]
    lea     rax, [rel rc_distinct]
    cmp     ecx, dword [rax]
    jge     .append
    lea     rdi, [rel rc_name]
    mov     eax, ecx
    shl     eax, 4
    add     rdi, rax
    mov     rsi, [rsp + 8]
    call    rc_strcmp
    test    eax, eax
    jz      .found
    inc     dword [rsp + 48]
    jmp     .find
.append:
    lea     rax, [rel rc_distinct]
    mov     eax, dword [rax]
    cmp     eax, 128
    jge     .skip_item
    lea     rdi, [rel rc_name]
    mov     ecx, eax
    shl     ecx, 4
    add     rdi, rcx
    mov     rsi, [rsp + 8]
    xor     ecx, ecx
.copy:
    mov     dl, byte [rsi + rcx]
    mov     byte [rdi + rcx], dl
    test    dl, dl
    jz      .copy_done
    inc     ecx
    cmp     ecx, 15
    jl      .copy
    mov     byte [rdi + 15], 0
.copy_done:
    lea     rax, [rel rc_distinct]
    mov     ecx, dword [rax]
    inc     ecx
    mov     dword [rax], ecx
    mov     dword [rsp + 48], ecx
    dec     dword [rsp + 48]
.found:
    inc     dword [rsp + 48]
    mov     ecx, dword [rsp + 48]
    inc     dword [r15 + rcx * 4 - 4]
.skip_item:
    inc     dword [rsp]
    jmp     .item
.next_day:
    inc     ebp
    jmp     .day
.pick:
    mov     dword [rsp + 16], 0
    mov     dword [rsp + 56], 0
    mov     dword [rsp + 48], 0
.best:
    mov     ecx, dword [rsp + 48]
    lea     rax, [rel rc_distinct]
    cmp     ecx, dword [rax]
    jge     .best_done
    mov     eax, dword [r15 + rcx * 4]
    cmp     eax, dword [rsp + 56]
    jl      .best_next
    jg      .best_new
    lea     rdi, [rel rc_name]
    mov     eax, ecx
    shl     eax, 4
    add     rdi, rax
    lea     rsi, [rel rc_name]
    mov     edx, dword [rsp + 16]
    shl     edx, 4
    add     rsi, rdx
    call    rc_strcmp
    test    eax, eax
    jge     .best_next
.best_new:
    mov     ecx, dword [rsp + 48]
    mov     dword [rsp + 16], ecx
    mov     eax, dword [r15 + rcx * 4]
    mov     dword [rsp + 56], eax
.best_next:
    inc     dword [rsp + 48]
    jmp     .best
.best_done:
    mov     dword [r14], 1
    lea     rax, [rel rc_name]
    mov     ecx, dword [rsp + 16]
    shl     ecx, 4
    add     rax, rcx
    add     rsp, 72
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
