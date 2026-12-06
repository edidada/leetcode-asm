; LeetCode 1763. Longest Nice Substring
; char *longestNiceSubstring(char *s)
; 枚举所有子串，用两个 26 位掩码分别记录小写、大写字母的出现情况。
; 当两个掩码相等时，子串中每个字母的大小写都成对出现，即为 nice 子串。
;
; System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区指针

default rel

section .bss
align 1
nice_buffer:
    resb 128

section .text
global longestNiceSubstring
longestNiceSubstring:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    xor     r11d, r11d              ; n = strlen(s)
.len:
    cmp     byte [rdi + r11], 0
    je      .len_done
    inc     r11d
    jmp     .len
.len_done:
    xor     r8d, r8d                ; bestStart
    xor     r9d, r9d                ; bestLen
    xor     r12d, r12d              ; i
.outer:
    cmp     r12d, r11d
    jge     .copy
    xor     r13d, r13d              ; lowMask
    xor     r14d, r14d              ; highMask
    mov     r15d, r12d              ; j
.inner:
    cmp     r15d, r11d
    jge     .next_i
    movzx   eax, byte [rdi + r15]
    cmp     eax, 'a'
    jb      .upper
    cmp     eax, 'z'
    ja      .upper
    sub     eax, 'a'
    mov     ebx, 1
    mov     ecx, eax
    shl     ebx, cl
    or      r13d, ebx               ; 记录小写字母
    jmp     .check
.upper:
    cmp     eax, 'A'
    jb      .check
    cmp     eax, 'Z'
    ja      .check
    sub     eax, 'A'
    mov     ebx, 1
    mov     ecx, eax
    shl     ebx, cl
    or      r14d, ebx               ; 记录大写字母
.check:
    cmp     r13d, r14d
    jne     .next_j
    mov     eax, r15d
    sub     eax, r12d
    inc     eax                     ; 长度 = j - i + 1
    cmp     eax, r9d
    jle     .next_j
    mov     r9d, eax
    mov     r8d, r12d
.next_j:
    inc     r15d
    jmp     .inner
.next_i:
    inc     r12d
    jmp     .outer

.copy:
    lea     r10, [rel nice_buffer]
    lea     rbx, [rdi + r8]         ; s + bestStart
    xor     ecx, ecx
.copy_loop:
    cmp     ecx, r9d
    jge     .term
    mov     al, byte [rbx + rcx]
    mov     byte [r10 + rcx], al
    inc     ecx
    jmp     .copy_loop
.term:
    mov     byte [r10 + rcx], 0
    mov     rax, r10

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
