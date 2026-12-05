; LeetCode 14. Longest Common Prefix
; char *longestCommonPrefix(char **strs, int strsSize)
; 复制第一个字符串作为候选前缀，再逐字符缩小。
;
; System V AMD64 ABI: rdi = strs, esi = strsSize, 返回值 rax

default rel

section .bss
lcp_buffer:
    resb 256

section .text
global longestCommonPrefix
longestCommonPrefix:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; strs
    mov     r12d, esi               ; strsSize
    lea     r13, [rel lcp_buffer]

    test    r12d, r12d
    jle     .empty

    mov     r14, qword [rbx]        ; strs[0]
    xor     ecx, ecx                ; prefix length

.copy_first:
    mov     al, byte [r14 + rcx]
    test    al, al
    jz      .copied
    mov     byte [r13 + rcx], al
    inc     ecx
    cmp     ecx, 255
    jb      .copy_first

.copied:
    mov     byte [r13 + rcx], 0
    mov     r15d, 1                 ; i = 1

.outer:
    cmp     r15d, r12d
    jge     .done
    mov     r14, qword [rbx + r15*8]
    xor     edx, edx                ; j = 0

.inner:
    cmp     edx, ecx
    jge     .truncate
    mov     al, byte [r13 + rdx]
    cmp     al, byte [r14 + rdx]
    jne     .truncate
    inc     edx
    jmp     .inner

.truncate:
    mov     ecx, edx
    mov     byte [r13 + rcx], 0
    test    ecx, ecx
    jz      .done
    inc     r15d
    jmp     .outer

.done:
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

.empty:
    mov     byte [r13], 0
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
