; LeetCode 791. Custom Sort String
; char* customSortString(char* order, char* s)
;
; 统计 s 中各字母次数，先按 order 顺序输出，再把剩下 26 个字母按字典序输出。

%define BUFSZ 512

section .bss
cnt: resd 512
buf: resb BUFSZ

section .bss
align 4
outptr: resq 1

section .text
global customSortString
customSortString:
    push    rbx
    lea     rbx, [rel cnt]
    xor     eax, eax
.clr:
    cmp     eax, 512
    jge     .clr_done
    mov     dword [rbx + rax*4], 0
    inc     eax
    jmp     .clr
.clr_done:
    ; 统计 s
    xor     ecx, ecx
.cnt:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .cnt_done
    inc     dword [rbx + rax*4]
    inc     ecx
    jmp     .cnt
.cnt_done:
    lea     r8, [rel buf]
    xor     r9d, r9d           ; 输出长度
    xor     ecx, ecx
.ord:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .ord_done
    mov     edx, [rbx + rax*4]
    test    edx, edx
    jz      .ord_next
.emit:
    mov     [r8 + r9], al
    inc     r9d
    dec     edx
    jnz     .emit
    mov     dword [rbx + rax*4], 0
.ord_next:
    inc     ecx
    jmp     .ord
.ord_done:
    xor     ecx, ecx
.rest:
    cmp     ecx, 512
    jge     .rest_done
    mov     edx, [rbx + rcx*4]
    test    edx, edx
    jz      .rest_next
    mov     eax, ecx
.emit2:
    mov     [r8 + r9], al
    inc     r9d
    dec     edx
    jnz     .emit2
.rest_next:
    inc     ecx
    jmp     .rest
.rest_done:
    movsxd  rax, r9d
    mov     byte [r8 + rax], 0
    mov     rax, r8
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits