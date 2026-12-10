; LeetCode 1079. Letter Tile Possibilities
; int numTilePossibilities(char* tiles)
;
; 统计每个字母的张数，然后回溯：每次选一张还有剩余的牌放在当前位，
; 该选择本身算一个新序列（长度 1..n 都计入），再递归往后接。

section .bss
align 4
lt_cnt: resd 26

section .text
global numTilePossibilities
numTilePossibilities:
    push    rbx
    push    r12
    mov     rbx, rdi
    lea     rdi, [rel lt_cnt]
    xor     eax, eax
    mov     ecx, 26
    rep stosd
    lea     r8, [rel lt_cnt]
.cl:
    movzx   eax, byte [rbx]
    test    al, al
    jz      .cld
    sub     eax, 65
    movsxd  rax, eax
    inc     dword [r8 + rax*4]
    inc     rbx
    jmp     .cl
.cld:
    call    lt_rec
    pop     r12
    pop     rbx
    ret

lt_rec:
    push    rbx
    push    r12
    push    r13
    sub     rsp, 8
    xor     r12d, r12d
    xor     r13d, r13d
.l:
    cmp     r13d, 26
    jge     .ld
    lea     rax, [rel lt_cnt]
    movsxd  rcx, r13d
    mov     edx, [rax + rcx*4]
    test    edx, edx
    jle     .ln
    dec     dword [rax + rcx*4]
    call    lt_rec
    lea     rcx, [rel lt_cnt]
    movsxd  rdx, r13d
    inc     dword [rcx + rdx*4]
    add     r12d, eax
    inc     r12d
.ln:
    inc     r13d
    jmp     .l
.ld:
    mov     eax, r12d
    add     rsp, 8
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits