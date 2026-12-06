; LeetCode 2120. Execution of All Suffix Instructions Staying in a Grid
; int *executeInstructions(int n, int *startPos, int startPosSize, char *s,
;                          int *returnSize)
; 对每个后缀起点分别模拟，一旦走出 n x n 网格就停止并记录步数。
;
; System V AMD64 ABI: edi = n, rsi = startPos, edx = startPosSize,
;                     rcx = s, r8 = returnSize

default rel

section .bss
exec_buffer:
    resd 10005

section .text
global executeInstructions
executeInstructions:
    push    rbx
    push    rbp
    push    r12
    push    r13

    mov     r13d, edi               ; n
    mov     r11d, dword [rsi]       ; start row
    mov     ebp, dword [rsi + 4]    ; start col
    mov     r10, rcx                ; s
    lea     r12, [rel exec_buffer]

    xor     ebx, ebx
.len_loop:
    cmp     byte [r10 + rbx], 0
    je      .len_done
    inc     ebx
    jmp     .len_loop
.len_done:
    mov     dword [r8], ebx         ; *returnSize = strlen(s)

    xor     esi, esi                ; suffix start
.outer:
    cmp     esi, ebx
    jge     .done
    mov     eax, r11d               ; row
    mov     edx, ebp                ; col
    xor     ecx, ecx                ; executed steps
    mov     edi, esi                ; instruction index
.inner:
    cmp     edi, ebx
    jge     .store
    movzx   r8d, byte [r10 + rdi]
    cmp     r8b, 'L'
    je      .left
    cmp     r8b, 'R'
    je      .right
    cmp     r8b, 'U'
    je      .up
    inc     eax                     ; 'D'
    jmp     .check
.left:
    dec     edx
    jmp     .check
.right:
    inc     edx
    jmp     .check
.up:
    dec     eax
.check:
    test    eax, eax
    js      .store
    cmp     eax, r13d
    jge     .store
    test    edx, edx
    js      .store
    cmp     edx, r13d
    jge     .store
    inc     ecx
    inc     edi
    jmp     .inner
.store:
    mov     dword [r12 + rsi*4], ecx
    inc     esi
    jmp     .outer

.done:
    mov     rax, r12
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
