; LeetCode 2262. Total Appeal of A String
; long long appealSum(char *s)
; 对每个位置 i，计算有多少个子串在该位置第一次出现字符 s[i]：左侧有 i-last[c] 种，
; 右侧有 n-i 种。累加所有字符的贡献。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
align 4
ap_last: resd 26

section .text
global appealSum
appealSum:
    push    rbx
    push    r12
    push    r13
    mov     r12, rdi
    lea     rbx, [rel ap_last]

    ; n = strlen(s)
    xor     r13, r13
.len_loop:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13
    jmp     .len_loop
.len_done:
    ; last[c] = -1
    mov     ecx, 26
.init:
    dec     ecx
    mov     dword [rbx + rcx*4], -1
    test    ecx, ecx
    jnz     .init

    xor     r8, r8                  ; i
    xor     r9, r9                  ; answer
.loop:
    cmp     r8, r13
    jge     .done
    movzx   ecx, byte [r12 + r8]
    sub     ecx, 'a'
    movsxd  rdx, dword [rbx + rcx*4]
    mov     r10, r8
    sub     r10, rdx                ; i - last[c]
    mov     r11, r13
    sub     r11, r8                 ; n - i
    imul    r10, r11
    add     r9, r10
    mov     dword [rbx + rcx*4], r8d
    inc     r8
    jmp     .loop

.done:
    mov     rax, r9
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
