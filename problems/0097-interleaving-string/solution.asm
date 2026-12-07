; LeetCode 97. Interleaving String
; int isInterleave(char *s1, char *s2, char *s3)
; 二维布尔 DP（静态 256x256 表，行跨度 1024 字节）。
;
; System V AMD64 ABI: rdi = s1, rsi = s2, rdx = s3

default rel

section .bss
align 16
il_dp:
    resd 65536

section .text
global isInterleave
isInterleave:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    sub     rsp, 8
    mov     r12, rdi
    mov     r13, rsi
    mov     r14, rdx
    xor     r15d, r15d
.l1:
    cmp     byte [r12 + r15], 0
    je      .l1_done
    inc     r15d
    jmp     .l1
.l1_done:
    xor     ebp, ebp
.l2:
    cmp     byte [r13 + rbp], 0
    je      .l2_done
    inc     ebp
    jmp     .l2
.l2_done:
    xor     ecx, ecx
.l3:
    cmp     byte [r14 + rcx], 0
    je      .l3_done
    inc     ecx
    jmp     .l3
.l3_done:
    mov     eax, r15d
    add     eax, ebp
    cmp     eax, ecx
    jne     .fail
    lea     r8, [rel il_dp]
    mov     dword [r8], 1
    xor     ecx, ecx
.row0:
    cmp     ecx, ebp
    jge     .rows
    mov     eax, dword [r8 + rcx * 4]
    movzx   edx, byte [r13 + rcx]
    cmp     dl, byte [r14 + rcx]
    jne     .row0_zero
    test    eax, eax
    jz      .row0_zero
    mov     dword [r8 + rcx * 4 + 4], 1
    inc     ecx
    jmp     .row0
.row0_zero:
    mov     dword [r8 + rcx * 4 + 4], 0
    inc     ecx
    jmp     .row0
.rows:
    mov     ecx, 1
.i:
    cmp     ecx, r15d
    jg      .finish
    mov     eax, ecx
    shl     eax, 10
    lea     rbx, [r8 + rax]
    mov     eax, dword [rbx - 1024]
    mov     edx, ecx
    dec     edx
    movzx   r9d, byte [r12 + rdx]
    cmp     r9b, byte [r14 + rdx]
    jne     .i_zero
    test    eax, eax
    jz      .i_zero
    mov     dword [rbx], 1
    jmp     .j_setup
.i_zero:
    mov     dword [rbx], 0
.j_setup:
    mov     r11d, 1
.j:
    cmp     r11d, ebp
    jg      .next_i
    mov     edx, ecx
    add     edx, r11d
    dec     edx
    mov     eax, dword [rbx + r11 * 4 - 4]
    movzx   r9d, byte [r13 + r11 - 1]
    cmp     r9b, byte [r14 + rdx]
    jne     .try_up
    test    eax, eax
    jnz     .set_one
.try_up:
    mov     eax, dword [rbx + r11 * 4 - 1024]
    mov     edx, ecx
    add     edx, r11d
    dec     edx
    mov     r10d, ecx
    dec     r10d
    movzx   r9d, byte [r12 + r10]
    cmp     r9b, byte [r14 + rdx]
    jne     .set_zero
    test    eax, eax
    jz      .set_zero
.set_one:
    mov     dword [rbx + r11 * 4], 1
    jmp     .j_next
.set_zero:
    mov     dword [rbx + r11 * 4], 0
.j_next:
    inc     r11d
    jmp     .j
.next_i:
    inc     ecx
    jmp     .i
.finish:
    movsxd  rax, r15d
    shl     rax, 10
    movsxd  rdx, ebp
    shl     rdx, 2
    add     rax, rdx
    mov     eax, dword [r8 + rax]
    jmp     .out
.fail:
    xor     eax, eax
.out:
    add     rsp, 8
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
