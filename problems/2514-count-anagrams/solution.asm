; LeetCode 2514. Count Anagrams
; int countAnagrams(char *s)
; 每个单词的不同排列数为 len! / (c1! * c2! * ...)，其中 ci 是各字母频次。
; 所有单词的排列数相乘，对 1e9+7 取模。
; 预处理阶乘与逆阶乘（费马小定理 + 快速幂），逐词统计字母频次。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
ca_fact:
    resd 100005
ca_invfact:
    resd 100005
ca_cnt:
    resd 26

section .text
global countAnagrams
countAnagrams:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r9d, 1000000007         ; MOD

    ; 求最长单词长度
    xor     r13d, r13d
    xor     ecx, ecx
    xor     edx, edx
.scan:
    movzx   eax, byte [r12 + rdx]
    test    al, al
    jz      .scan_end
    cmp     al, ' '
    je      .space
    inc     ecx
    inc     edx
    jmp     .scan
.space:
    cmp     ecx, r13d
    jle     .space_reset
    mov     r13d, ecx
.space_reset:
    xor     ecx, ecx
    inc     edx
    jmp     .scan
.scan_end:
    cmp     ecx, r13d
    jle     .scan_done
    mov     r13d, ecx
.scan_done:
    ; 阶乘
    lea     rbx, [rel ca_fact]
    mov     dword [rbx], 1
    mov     ecx, 1
.fact:
    cmp     ecx, r13d
    jg      .fact_done
    mov     eax, dword [rbx + rcx*4 - 4]
    call    .ca_mulmod
    mov     dword [rbx + rcx*4], eax
    inc     ecx
    jmp     .fact
.fact_done:
    ; 逆阶乘
    lea     rbp, [rel ca_invfact]
    mov     eax, dword [rbx + r13*4]
    mov     ecx, 1000000005
    call    .ca_powmod
    mov     dword [rbp + r13*4], eax
    mov     ecx, r13d
.inv:
    test    ecx, ecx
    jle     .inv_done
    mov     eax, dword [rbp + rcx*4]
    call    .ca_mulmod
    mov     dword [rbp + rcx*4 - 4], eax
    dec     ecx
    jmp     .inv
.inv_done:
    mov     r14d, 1                 ; answer
    xor     r15d, r15d              ; index into s

.words:
    movzx   eax, byte [r12 + r15]
    test    al, al
    jz      .finish
    cmp     al, ' '
    jne     .word_start
    inc     r15d
    jmp     .words

.word_start:
    lea     rdi, [rel ca_cnt]
    mov     ecx, 26
    xor     eax, eax
    rep     stosd
    xor     r13d, r13d              ; word length
.letters:
    movzx   eax, byte [r12 + r15]
    test    al, al
    jz      .word_end
    cmp     al, ' '
    je      .word_end
    sub     eax, 'a'
    lea     rdi, [rel ca_cnt]
    inc     dword [rdi + rax*4]
    inc     r13d
    inc     r15d
    jmp     .letters
.word_end:
    ; answer *= len!
    mov     eax, dword [rbx + r13*4]
    mov     ecx, r14d
    call    .ca_mulmod
    mov     r14d, eax
    ; answer *= 1 / (c1! ... c26!)
    lea     rdi, [rel ca_cnt]
    xor     r8d, r8d
.cnt_loop:
    cmp     r8d, 26
    jge     .word_done
    mov     ecx, dword [rdi + r8*4]
    test    ecx, ecx
    jz      .cnt_next
    mov     eax, dword [rbp + rcx*4]
    mov     ecx, r14d
    call    .ca_mulmod
    mov     r14d, eax
.cnt_next:
    inc     r8d
    jmp     .cnt_loop
.word_done:
    jmp     .words

.finish:
    mov     eax, r14d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; eax * ecx mod MOD，结果在 eax；clobber rdx
.ca_mulmod:
    imul    rax, rcx
    xor     edx, edx
    div     r9
    mov     eax, edx
    ret

; eax^ecx mod MOD，结果在 eax
.ca_powmod:
    mov     r10d, eax
    mov     r11d, 1
.pw_loop:
    test    ecx, ecx
    jz      .pw_done
    test    ecx, 1
    jz      .pw_sq
    mov     eax, r11d
    imul    rax, r10
    xor     edx, edx
    div     r9
    mov     r11d, edx
.pw_sq:
    mov     eax, r10d
    imul    rax, r10
    xor     edx, edx
    div     r9
    mov     r10d, edx
    shr     ecx, 1
    jmp     .pw_loop
.pw_done:
    mov     eax, r11d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
