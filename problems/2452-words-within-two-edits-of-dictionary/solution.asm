; LeetCode 2452. Words Within Two Edits of Dictionary
; char **twoEditWords(char **queries, int queriesSize, char **dictionary,
;                     int dictionarySize, int *returnSize)
; 对每个查询词检查字典中是否存在逐字符差异不超过 2 的单词，收集所有满足条件的查询词。
;
; System V AMD64 ABI: rdi = queries, esi = queriesSize, rdx = dictionary,
;                    ecx = dictionarySize, r8 = returnSize, 返回值 rax

default rel

section .bss
align 8
tw_out:
    resq 128

section .text
; rdi = 单词 a, rsi = 单词 b -> eax = 差异字符数（最多累计到 3）
tw_diff:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    mov     dl, byte [rdi + rcx]
    mov     r8b, byte [rsi + rcx]
    cmp     dl, r8b
    je      .same
    inc     eax
    cmp     eax, 3
    jge     .done
.same:
    test    dl, dl
    jz      .done
    test    r8b, r8b
    jz      .done
    inc     ecx
    jmp     .loop
.done:
    ret

global twoEditWords
twoEditWords:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24
    mov     qword [rsp + 8], r8     ; 保存 returnSize 指针

    mov     rbx, rdi                ; queries
    mov     ebp, esi                ; queriesSize
    mov     r12, rdx                ; dictionary
    mov     r13d, ecx               ; dictionarySize
    lea     r14, [rel tw_out]
    xor     r15d, r15d              ; 输出个数

    mov     dword [rsp], 0          ; 查询词下标
.query_loop:
    mov     eax, dword [rsp]
    cmp     eax, ebp
    jge     .done
    mov     dword [rsp + 4], 0      ; 字典下标
.dict_loop:
    mov     ecx, dword [rsp + 4]
    cmp     ecx, r13d
    jge     .query_next
    mov     r10d, dword [rsp]
    mov     rdi, qword [rbx + r10 * 8]
    mov     rsi, qword [r12 + rcx * 8]
    call    tw_diff
    cmp     eax, 2
    jg      .dict_next

    mov     edx, dword [rsp]
    mov     rax, qword [rbx + rdx * 8]
    mov     qword [r14 + r15 * 8], rax
    inc     r15d
    jmp     .query_next

.dict_next:
    inc     dword [rsp + 4]
    jmp     .dict_loop
.query_next:
    inc     dword [rsp]
    jmp     .query_loop

.done:
    mov     rax, qword [rsp + 8]
    mov     dword [rax], r15d
    mov     rax, r14
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
