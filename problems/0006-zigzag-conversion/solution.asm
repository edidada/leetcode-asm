; LeetCode 6. Zigzag Conversion
; char *convert(char *s, int numRows)
;
; numRows == 1 或 numRows >= 串长时原样输出；否则按周期 cycle = 2*numRows-2
; 逐行取字符：每行先取 i，再取 i + cycle - 2*row（首末行没有第二个）。
; 结果写入 .bss 静态缓冲区（题面保证串长 <= 1000）。
;
; System V AMD64 ABI: rdi = s, esi = numRows

default rel

section .bss
cv_buf: resb 1024

section .text

global convert
convert:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r14d, esi               ; numRows
    lea     rbx, [rel cv_buf]

    xor     r13d, r13d              ; len
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    cmp     r14d, 1
    jle     .copy
    cmp     r14d, r13d
    jge     .copy

    mov     eax, r14d               ; cycle = 2*numRows - 2
    add     eax, eax
    sub     eax, 2
    mov     r15d, eax

    xor     r10d, r10d              ; 输出下标
    xor     r8d, r8d                ; row
.row:
    cmp     r8d, r14d
    jge     .zig_done
    mov     r9d, r8d                ; i = row
.iter:
    cmp     r9d, r13d
    jge     .row_next
    movsxd  rcx, r9d
    mov     al, byte [r12 + rcx]
    movsxd  rdx, r10d
    mov     byte [rbx + rdx], al
    inc     r10d

    test    r8d, r8d
    jz      .adv
    mov     eax, r14d
    dec     eax
    cmp     r8d, eax
    je      .adv
    mov     eax, r15d               ; k = i + cycle - 2*row
    sub     eax, r8d
    sub     eax, r8d
    add     eax, r9d
    cmp     eax, r13d
    jge     .adv
    movsxd  rcx, eax
    mov     dl, byte [r12 + rcx]
    movsxd  rcx, r10d
    mov     byte [rbx + rcx], dl
    inc     r10d
.adv:
    add     r9d, r15d
    jmp     .iter
.row_next:
    inc     r8d
    jmp     .row
.zig_done:
    movsxd  rdx, r10d
    mov     byte [rbx + rdx], 0
    jmp     .ret

.copy:
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cp_done
    mov     al, byte [r12 + rcx]
    mov     byte [rbx + rcx], al
    inc     ecx
    jmp     .cp
.cp_done:
    mov     byte [rbx + rcx], 0
.ret:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
