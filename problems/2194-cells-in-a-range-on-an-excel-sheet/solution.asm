; LeetCode 2194. Cells in a Range on an Excel Sheet
; char **cellsInRange(char *s, int *returnSize)
; 解析 "<col1><row1>:<col2><row2>"，按列优先、行次之的顺序枚举单元格，拼成 "<col><row>"。
;
; System V AMD64 ABI: rdi = s, rsi = returnSize

default rel

section .bss
align 8
cr_pool:  resb 4000
cr_ptrs:  resq 400

section .text
global cellsInRange
cellsInRange:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; returnSize
    lea     rbx, [rel cr_pool]      ; 每个单元格固定占 8 字节
    movzx   r14d, byte [r12]        ; col1 的 ASCII

    ; 解析 row1
    lea     rsi, [r12 + 1]
    xor     ebp, ebp
.r1:
    movzx   eax, byte [rsi]
    sub     eax, '0'
    cmp     eax, 9
    ja      .r1done
    imul    ebp, ebp, 10
    add     ebp, eax
    inc     rsi
    jmp     .r1
.r1done:
    inc     rsi                     ; 跳过 ':'
    movzx   r15d, byte [rsi]        ; col2
    inc     rsi
    xor     r8d, r8d                ; row2
.r2:
    movzx   eax, byte [rsi]
    sub     eax, '0'
    cmp     eax, 9
    ja      .r2done
    imul    r8d, r8d, 10
    add     r8d, eax
    inc     rsi
    jmp     .r2
.r2done:
    xor     r10d, r10d              ; 输出个数
    mov     ecx, r14d               ; 当前列
.colloop:
    cmp     ecx, r15d
    jg      .done
    mov     r9d, ebp                ; 当前行
.rowloop:
    cmp     r9d, r8d
    jg      .nextcol

    mov     [rbx], cl               ; 列字母
    mov     eax, r9d                ; 行号
    lea     rsi, [rbx + 5]
    mov     byte [rsi], 0
    mov     edi, 10
    cmp     eax, 0
    jne     .digits
    dec     rsi
    mov     byte [rsi], '0'
    jmp     .revdone
.digits:
    xor     edx, edx
    div     edi
    add     dl, '0'
    dec     rsi
    mov     [rsi], dl
    test    eax, eax
    jnz     .digits
.revdone:
    ; 数字串平移到 [rbx+1]
    lea     rdi, [rbx + 1]
.copy:
    mov     al, [rsi]
    mov     [rdi], al
    inc     rsi
    inc     rdi
    test    al, al
    jz      .copydone
    jmp     .copy
.copydone:
    lea     rsi, [rel cr_ptrs]
    movsxd  rax, r10d
    mov     [rsi + rax*8], rbx
    inc     r10d
    add     rbx, 8

    inc     r9d
    jmp     .rowloop
.nextcol:
    inc     ecx
    jmp     .colloop
.done:
    mov     [r13], r10d
    lea     rax, [rel cr_ptrs]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits