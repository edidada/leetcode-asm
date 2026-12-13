; LeetCode 127. Word Ladder
; int ladderLength(char *beginWord, char *endWord, char **wordList, int wordListSize)
;
; 按层 BFS：每层把与当前层单词恰好相差一个字母的未访问词入队，
; 第一次命中的层号就是最短转换序列长度。所有大数组都经基址寄存器访问（PIE 安全）。

default rel

section .bss
align 8
q127a:  resq 5001
q127b:  resq 5001
vis127: resb 5001
bw127:  resq 1
ei127:  resd 1
cc127:  resd 1
nc127:  resd 1
lv127:  resd 1

section .text

global ladderLength
ladderLength:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rsi
    mov     rbp, rdx
    mov     ebx, ecx
    mov     [bw127], rdi
    lea     r13, [rel q127a]
    lea     r14, [rel q127b]
    lea     r15, [rel vis127]

    mov     dword [ei127], -1
    xor     ecx, ecx
.find_end:
    cmp     ecx, ebx
    jge     .find_done
    mov     rdi, [rbp + rcx*8]
    mov     rsi, r12
    call    .streq
    test    eax, eax
    jz      .fe_next
    mov     [ei127], ecx
    jmp     .find_done
.fe_next:
    inc     ecx
    jmp     .find_end
.find_done:
    cmp     dword [ei127], 0
    jl      .ret0

    xor     ecx, ecx
.clr:
    cmp     ecx, ebx
    jge     .clr_done
    mov     byte [r15 + rcx], 0
    inc     ecx
    jmp     .clr
.clr_done:
    mov     rax, [bw127]
    mov     [r13], rax
    mov     dword [cc127], 1
    mov     dword [lv127], 1
.lvl:
    xor     r8d, r8d
    mov     dword [nc127], 0
    mov     r10d, [cc127]
.cur:
    cmp     r8d, r10d
    jge     .lvl_done
    mov     rdi, [r13 + r8*8]
    xor     ecx, ecx
.scan:
    cmp     ecx, ebx
    jge     .scan_done
    cmp     byte [r15 + rcx], 0
    jne     .scan_next
    mov     rsi, [rbp + rcx*8]
    call    .dist1
    test    eax, eax
    jz      .scan_next
    mov     byte [r15 + rcx], 1
    cmp     ecx, [ei127]
    je      .found
    mov     rax, [rbp + rcx*8]
    mov     edx, [nc127]
    mov     [r14 + rdx*8], rax
    inc     dword [nc127]
.scan_next:
    inc     ecx
    jmp     .scan
.scan_done:
    inc     r8d
    jmp     .cur
.lvl_done:
    mov     eax, [nc127]
    test    eax, eax
    jz      .ret0
    xor     ecx, ecx
.cp:
    cmp     ecx, eax
    jge     .cp_done
    mov     rdx, [r14 + rcx*8]
    mov     [r13 + rcx*8], rdx
    inc     ecx
    jmp     .cp
.cp_done:
    mov     eax, [nc127]
    mov     [cc127], eax
    inc     dword [lv127]
    jmp     .lvl
.found:
    mov     eax, [lv127]
    inc     eax
    jmp     .ret
.ret0:
    xor     eax, eax
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

.streq:
    push    rcx
    xor     ecx, ecx
.se_loop:
    mov     al, [rdi + rcx]
    mov     dl, [rsi + rcx]
    cmp     al, dl
    jne     .se_no
    test    al, al
    jz      .se_yes
    inc     ecx
    jmp     .se_loop
.se_yes:
    mov     eax, 1
    pop     rcx
    ret
.se_no:
    xor     eax, eax
    pop     rcx
    ret

.dist1:
    push    rcx
    xor     ecx, ecx
    xor     eax, eax
.d1_loop:
    mov     dl, [rdi + rcx]
    mov     r11b, [rsi + rcx]
    test    dl, dl
    jz      .d1_end
    cmp     dl, r11b
    je      .d1_next
    inc     eax
    cmp     eax, 2
    jge     .d1_no
.d1_next:
    inc     ecx
    jmp     .d1_loop
.d1_end:
    test    r11b, r11b
    jnz     .d1_no
    cmp     eax, 1
    jne     .d1_no
    mov     eax, 1
    pop     rcx
    ret
.d1_no:
    xor     eax, eax
    pop     rcx
    ret