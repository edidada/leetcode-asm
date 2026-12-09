; LeetCode 2138. Divide a String Into Groups of Size k
; char **divideString(char *s, int k, char fill, int *returnSize)
; 每 k 个字符一组，最后一组不足时用 fill 补齐。
;
; System V AMD64 ABI: rdi = s, esi = k, dl = fill, rcx = returnSize

default rel

section .bss
align 8
dg_pool: resb 4000
dg_ptrs: resq 300

section .text
global divideString
divideString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13d, esi               ; k
    movzx   r14d, dl                ; fill
    mov     r15, rcx                ; returnSize
    lea     rbx, [rel dg_pool]

    ; 字符串长度
    xor     ecx, ecx
.len:
    cmp     byte [r12 + rcx], 0
    je      .lendone
    inc     ecx
    jmp     .len
.lendone:
    mov     r8d, ecx                ; len

    ; 组数 = ceil(len / k)
    mov     eax, r8d
    xor     edx, edx
    div     r13d
    test    edx, edx
    jz      .groups
    inc     eax
.groups:
    mov     r9d, eax                ; 组数；eax 在下面被复用，先存起来
    mov     ebp, eax                ; 组数
    xor     r10d, r10d              ; 组下标
.gloop:
    cmp     r10d, ebp
    jge     .done
    ; 本组起始下标 = g * k
    mov     eax, r10d
    imul    eax, r13d               ; start
    mov     r11d, eax
    xor     edx, edx                ; j
.cloop:
    cmp     edx, r13d
    jge     .gend
    lea     eax, [r11d + edx]       ; 源下标
    cmp     eax, r8d
    jl      .take
    mov     [rbx + rdx], r14b
    jmp     .cnext
.take:
    cdqe
    movzx   ecx, byte [r12 + rax]
    movsxd  rax, edx
    mov     [rbx + rax], cl
.cnext:
    inc     edx
    jmp     .cloop
.gend:
    movsxd  rax, r13d
    mov     byte [rbx + rax], 0
    lea     rcx, [rel dg_ptrs]
    movsxd  rax, r10d
    mov     [rcx + rax*8], rbx
    movsxd  rax, r13d
    add     rbx, rax
    add     rbx, 1
    inc     r10d
    jmp     .gloop
.done:
    mov     [r15], ebp
    lea     rax, [rel dg_ptrs]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits