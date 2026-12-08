; LeetCode 3474. Lexicographically Smallest Generated String
; char *generateString(char *str1, char *str2)
; word has length n+m-1.  First place every 'T' occurrence of str2, then
; fill unknown positions with 'a'.  Finally, for every 'F' window that still
; equals str2, change the rightmost still-modifiable position to 'b'.
;
; System V AMD64 ABI: rdi = str1, rsi = str2, return value rax

default rel

section .bss
align 1
gs_word:
    resb 11000
gs_mod:
    resb 11000
gs_m:
    resd 1

section .text
global generateString
generateString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; str1
    mov     r13, rsi                ; str2

    xor     r15d, r15d
.len1:
    cmp     byte [r12 + r15], 0
    je      .len1_done
    inc     r15d
    jmp     .len1
.len1_done:
    xor     eax, eax
.len2:
    cmp     byte [r13 + rax], 0
    je      .len2_done
    inc     eax
    jmp     .len2
.len2_done:
    mov     dword [rel gs_m], eax
    mov     r14d, r15d
    add     r14d, eax
    dec     r14d                    ; L = n + m - 1

    lea     r9, [rel gs_word]
    lea     r10, [rel gs_mod]

    ; clear word[0..L] and mod[0..L-1]
    xor     ecx, ecx
.clear_word:
    cmp     ecx, r14d
    jg      .word_cleared
    mov     byte [r9 + rcx], 0
    inc     ecx
    jmp     .clear_word
.word_cleared:
    xor     ecx, ecx
.clear_mod:
    cmp     ecx, r14d
    jge     .mod_cleared
    mov     byte [r10 + rcx], 1
    inc     ecx
    jmp     .clear_mod
.mod_cleared:

    ; place all forced T windows
    xor     ebx, ebx                ; i
.t_loop:
    cmp     ebx, r15d
    jge     .t_done
    cmp     byte [r12 + rbx], 'T'
    jne     .t_next
    xor     ebp, ebp                ; j
.tj_loop:
    cmp     ebp, dword [rel gs_m]
    jge     .t_next
    movsxd  r8, ebx
    add     r8, rbp                 ; pos = i + j
    movzx   eax, byte [r13 + rbp]
    movzx   edx, byte [r9 + r8]
    test    edx, edx
    jz      .t_store
    cmp     edx, eax
    jne     .fail
.t_store:
    mov     byte [r9 + r8], al
    mov     byte [r10 + r8], 0
    inc     ebp
    jmp     .tj_loop
.t_next:
    inc     ebx
    jmp     .t_loop
.t_done:

    ; unknown positions become 'a'
    xor     ecx, ecx
.fill_loop:
    cmp     ecx, r14d
    jge     .fill_done
    cmp     byte [r9 + rcx], 0
    jne     .fill_next
    mov     byte [r9 + rcx], 'a'
.fill_next:
    inc     ecx
    jmp     .fill_loop
.fill_done:

    ; verify F windows
    xor     ebx, ebx
.f_loop:
    cmp     ebx, r15d
    jge     .success
    cmp     byte [r12 + rbx], 'F'
    jne     .f_next

    mov     ebp, 1                  ; matched
    xor     ecx, ecx
.fj_loop:
    cmp     ecx, dword [rel gs_m]
    jge     .match_done
    movsxd  r8, ebx
    add     r8, rcx
    movzx   eax, byte [r9 + r8]
    cmp     al, byte [r13 + rcx]
    je      .fj_next
    xor     ebp, ebp
.fj_next:
    inc     ecx
    jmp     .fj_loop
.match_done:
    test    ebp, ebp
    jz      .f_next

    ; change the rightmost modifiable character in this window
    mov     eax, dword [rel gs_m]
    lea     ecx, [rbx + rax - 1]
.scan_mod:
    cmp     ecx, ebx
    jl      .fail
    cmp     byte [r10 + rcx], 0
    jne     .fix
    dec     ecx
    jmp     .scan_mod
.fix:
    mov     byte [r9 + rcx], 'b'
    mov     byte [r10 + rcx], 0

.f_next:
    inc     ebx
    jmp     .f_loop

.success:
    movsxd  rcx, r14d
    mov     byte [r9 + rcx], 0
    mov     rax, r9
    jmp     .out

.fail:
    mov     byte [r9], 0
    mov     rax, r9
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
