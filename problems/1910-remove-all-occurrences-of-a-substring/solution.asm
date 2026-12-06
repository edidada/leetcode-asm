; LeetCode 1910. Remove All Occurrences of a Substring
; char *removeOccurrences(char *s, char *part)
; 把 s 复制到静态缓冲区，反复查找最左侧的 part：
; 找到后把后面的内容整体左移覆盖它，再从缓冲区开头重新查找，直到不存在。
;
; System V AMD64 ABI: rdi = s, rsi = part, 返回值 rax

default rel

section .bss
ro_buffer:
    resb 1005

section .text
global removeOccurrences
removeOccurrences:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r13, rsi                ; part
    lea     r15, [rel ro_buffer]

    xor     ecx, ecx
.copy:
    mov     al, byte [r12 + rcx]
    mov     byte [r15 + rcx], al
    test    al, al
    jz      .copied
    inc     ecx
    jmp     .copy

.copied:
    xor     r14d, r14d              ; part 长度
.plen:
    cmp     byte [r13 + r14], 0
    je      .have_plen
    inc     r14d
    jmp     .plen
.have_plen:
    test    r14d, r14d
    jz      .not_found

.search:
    xor     ebx, ebx                ; 当前扫描位置
.scan:
    cmp     byte [r15 + rbx], 0
    je      .not_found
    lea     rdx, [r15 + rbx]
    xor     ecx, ecx
.cmp:
    mov     al, byte [r13 + rcx]
    test    al, al
    jz      .found
    cmp     al, byte [rdx + rcx]
    jne     .next
    inc     ecx
    jmp     .cmp
.next:
    inc     ebx
    jmp     .scan

.found:
    lea     rsi, [r15 + rbx]
    add     rsi, rcx                ; 源：匹配之后的内容
    mov     rdi, r15
    add     rdi, rbx                ; 目标：匹配起点
.shift:
    mov     al, byte [rsi]
    mov     byte [rdi], al
    inc     rsi
    inc     rdi
    test    al, al
    jnz     .shift
    jmp     .search

.not_found:
    mov     rax, r15

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
