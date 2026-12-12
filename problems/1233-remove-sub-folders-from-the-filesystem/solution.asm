; LeetCode 1233. Remove Sub-Folders from the Filesystem
; char*** removeSubfolders(char** folder, int folderSize, int* returnSize)
;
; 先按字典序排序，再顺序扫描：若当前串以「上一个保留的串 + '/'」开头，则它是子目录。

extern qsort
extern malloc

section .text

; int str_cmp(const void* a, const void* b) —— 比较 *(char**)a 与 *(char**)b
str_cmp:
    push    rbx
    mov     rbx, [rdi]
    mov     rdx, [rsi]
.l:
    movzx   eax, byte [rbx]
    movzx   ecx, byte [rdx]
    cmp     eax, ecx
    jne     .d
    test    eax, eax
    jz      .d
    inc     rbx
    inc     rdx
    jmp     .l
.d:
    sub     eax, ecx
    pop     rbx
    ret

; char* str_dup(char* s)
str_dup:
    push    rbx
    push    r12
    push    r13
    mov     rbx, rdi
    xor     eax, eax
.len:
    cmp     byte [rbx + rax], 0
    je      .got
    inc     rax
    jmp     .len
.got:
    lea     r12, [rax + 1]
    mov     rdi, r12
    call    malloc wrt ..plt
    mov     r13, rax
    mov     rdi, rax
    mov     rsi, rbx
    mov     rcx, r12
    rep movsb
    mov     rax, r13
    pop     r13
    pop     r12
    pop     rbx
    ret

global removeSubfolders
removeSubfolders:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi                  ; folder
    mov     r12d, esi                 ; folderSize
    mov     r13, rdx                  ; returnSize

    movsxd  rdi, r12d
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     r14, rax                  ; 指针数组（排序用）

    xor     ecx, ecx
.cp:
    cmp     ecx, r12d
    jge     .go
    mov     rax, [rbx + rcx*8]
    mov     [r14 + rcx*8], rax
    inc     ecx
    jmp     .cp
.go:
    mov     rdi, r14
    movsxd  rsi, r12d
    mov     edx, 8
    lea     rcx, [rel str_cmp]
    call    qsort wrt ..plt

    movsxd  rdi, r12d
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     r15, rax                  ; 输出数组

    mov     rdi, [r14]
    call    str_dup
    mov     [r15], rax
    mov     ebp, 1                    ; 已保留个数
    mov     rbx, [r14]                ; prev

.li:
    cmp     r12d, 1
    jle     .fini
    add     r14, 8
    dec     r12d
    mov     rdi, [r14]                ; s
    mov     rsi, rbx                  ; prev
    xor     ecx, ecx
.pc:
    mov     al, [rsi + rcx]
    test    al, al
    jz      .pfx
    cmp     al, [rdi + rcx]
    jne     .keep
    inc     ecx
    jmp     .pc
.pfx:
    cmp     byte [rdi + rcx], '/'
    je      .li                       ; 是子目录，跳过
.keep:
    mov     rdi, [r14]
    call    str_dup
    movsxd  rcx, ebp
    mov     [r15 + rcx*8], rax
    inc     ebp
    mov     rbx, [r14]
    jmp     .li
.fini:
    mov     [r13], ebp
    mov     edi, 8
    call    malloc wrt ..plt
    mov     [rax], r15
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits