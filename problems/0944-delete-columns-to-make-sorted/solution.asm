; LeetCode 944. Delete Columns to Make Sorted
; int minDeletionSize(char** strs, int strsSize)
;
; 逐列检查相邻字符串是否非降序，出现逆序则该列必须删除。

section .text
global minDeletionSize
minDeletionSize:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    ; 列数 = strlen(strs[0])
    mov     rdi, [rbx]
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .lend
    inc     ecx
    jmp     .len
.lend:
    mov     r13d, ecx          ; 列数
    xor     r14d, r14d         ; 删除列数
    xor     r15d, r15d         ; 列
.col:
    cmp     r15d, r13d
    jge     .cold
    mov     ebp, 1             ; 行
.row:
    cmp     ebp, r12d
    jge     .nextcol
    movsxd  rax, ebp
    mov     rsi, [rbx + rax*8]
    mov     eax, ebp
    dec     eax
    movsxd  rax, eax
    mov     rdi, [rbx + rax*8]
    movsxd  rcx, r15d
    mov     al, [rsi + rcx]
    cmp     al, [rdi + rcx]
    jae     .ok
    inc     r14d
    jmp     .nextcol
.ok:
    inc     ebp
    jmp     .row
.nextcol:
    inc     r15d
    jmp     .col
.cold:
    mov     eax, r14d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits