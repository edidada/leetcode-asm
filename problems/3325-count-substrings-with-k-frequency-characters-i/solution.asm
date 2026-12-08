; LeetCode 3325. Count Substrings With K-Frequency Characters I
; int numberOfSubstrings(char *s, int k)
; 答案 = 全部子串数 - “每个字符出现次数都 < k” 的子串数。
; 后者用滑动窗口：不断右移右端点，必要时左移左端点。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

default rel

section .bss
align 4
t3325_cnt:
    resd 26

section .text
global numberOfSubstrings
numberOfSubstrings:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    xor     r13d, r13d              ; n
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    ; total = n * (n + 1) / 2
    mov     rax, r13
    imul    rax, r13
    add     rax, r13
    shr     rax, 1
    mov     r14, rax
    test    esi, esi
    jle     .all                    ; k <= 0 时所有子串都满足

    lea     rdi, [rel t3325_cnt]
    xor     eax, eax
    mov     ecx, 26
    rep stosd

    lea     r8, [rel t3325_cnt]
    xor     r9d, r9d                ; l
    xor     r10d, r10d              ; r
    xor     r11d, r11d              ; 所有字符频率都 < k 的子串数
.rloop:
    cmp     r10d, r13d
    jge     .fin
    movzx   eax, byte [r12 + r10]
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    mov     ecx, dword [r8 + rax*4]
    cmp     ecx, esi
    jl      .addcnt
.shrink:
    movzx   edx, byte [r12 + r9]
    sub     edx, 'a'
    dec     dword [r8 + rdx*4]
    inc     r9d
    mov     ecx, dword [r8 + rax*4]
    cmp     ecx, esi
    jge     .shrink
.addcnt:
    mov     ecx, r10d
    sub     ecx, r9d
    inc     ecx
    add     r11, rcx
    inc     r10d
    jmp     .rloop
.fin:
    sub     r14, r11
    mov     rax, r14
    jmp     .ret
.all:
    mov     rax, r14
.ret:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
