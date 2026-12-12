; LeetCode 79. Word Search
; bool exist(char **board, int boardSize, int *boardColSize, char *word)

default rel

section .rodata
ws_dirs: db -1,0, 1,0, 0,-1, 0,1

section .bss
align 8
ws_rows:  resd 1
ws_cols:  resd 1
ws_len:   resd 1
ws_word:  resq 1
ws_board: resq 1

section .text

; ws_dfs(edi = r, esi = c, edx = idx)
ws_dfs:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi
    mov     r13d, esi
    mov     r14d, edx

    mov     rax, [rel ws_board]
    movsxd  rcx, r12d
    mov     rdx, [rax + rcx*8]
    movsxd  rcx, r13d
    movzx   eax, byte [rdx + rcx]
    mov     rdx, [rel ws_word]
    movsxd  rcx, r14d
    movzx   ebx, byte [rdx + rcx]
    cmp     eax, ebx
    jne     .fail

    mov     ecx, r14d
    inc     ecx
    cmp     ecx, [rel ws_len]
    jne     .go
    mov     eax, 1
    jmp     .done

.go:
    mov     rax, [rel ws_board]
    movsxd  rcx, r12d
    mov     rdx, [rax + rcx*8]
    movsxd  rcx, r13d
    mov     byte [rdx + rcx], 0

    xor     r15d, r15d
.dir_loop:
    cmp     r15d, 4
    jge     .no_found
    lea     rax, [rel ws_dirs]
    movsxd  rcx, r15d
    movsx   edx, byte [rax + rcx*2]
    movsx   esi, byte [rax + rcx*2 + 1]
    mov     edi, r12d
    add     edi, edx
    js      .next
    cmp     edi, [rel ws_rows]
    jge     .next
    mov     edx, r13d
    add     edx, esi
    js      .next
    cmp     edx, [rel ws_cols]
    jge     .next
    mov     esi, edx
    mov     edx, r14d
    inc     edx
    call    ws_dfs
    test    eax, eax
    jnz     .ok_found
.next:
    inc     r15d
    jmp     .dir_loop

.ok_found:
    mov     rax, [rel ws_board]
    movsxd  rcx, r12d
    mov     rdx, [rax + rcx*8]
    movsxd  rcx, r13d
    mov     [rdx + rcx], bl
    mov     eax, 1
    jmp     .done

.no_found:
    mov     rax, [rel ws_board]
    movsxd  rcx, r12d
    mov     rdx, [rax + rcx*8]
    movsxd  rcx, r13d
    mov     [rdx + rcx], bl
    xor     eax, eax
    jmp     .done

.fail:
    xor     eax, eax

.done:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

global exist
exist:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     [rel ws_board], rdi
    mov     [rel ws_rows], esi
    mov     eax, [rdx]
    mov     [rel ws_cols], eax
    mov     [rel ws_word], rcx

    xor     eax, eax
.wlen:
    movsxd  r8, eax
    cmp     byte [rcx + r8], 0
    je      .wlen_done
    inc     eax
    jmp     .wlen
.wlen_done:
    mov     [rel ws_len], eax
    test    eax, eax
    jz      .false

    xor     r12d, r12d
.row:
    cmp     r12d, [rel ws_rows]
    jge     .false
    xor     r13d, r13d
.col:
    cmp     r13d, [rel ws_cols]
    jge     .row_next
    mov     edi, r12d
    mov     esi, r13d
    xor     edx, edx
    call    ws_dfs
    test    eax, eax
    jnz     .true
    inc     r13d
    jmp     .col
.row_next:
    inc     r12d
    jmp     .row

.true:
    mov     eax, 1
    jmp     .out
.false:
    xor     eax, eax
.out:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
