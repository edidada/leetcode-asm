; LeetCode 3306. Count of Substrings Containing Every Vowel and K Consonants II
; long long countOfSubstrings(char *word, int k)
; 与 3305 相同：答案 = atMost(k) - atMost(k-1)，滑动窗口 O(n)。
;
; System V AMD64 ABI: rdi = word, esi = k, 返回值 rax

default rel

section .rodata
align 1
vowel_map3306:
    times 'a' db 0xFF
    db 0                        ; a
    times 3 db 0xFF             ; b c d
    db 1                        ; e
    times 3 db 0xFF             ; f g h
    db 2                        ; i
    times 5 db 0xFF             ; j k l m n
    db 3                        ; o
    times 5 db 0xFF             ; p q r s t
    db 4                        ; u
    times (256 - 'u' - 1) db 0xFF

section .text
global countOfSubstrings
countOfSubstrings:
    push    rbx
    push    r12
    mov     r12d, esi               ; k
    call    t3306_atmost
    mov     rbx, rax
    mov     esi, r12d
    dec     esi
    call    t3306_atmost
    sub     rbx, rax
    mov     rax, rbx
    pop     r12
    pop     rbx
    ret

; ---------------------------------------------------------------
; t3306_atmost: 元音齐全且辅音数 <= k 的子串数
;   rdi = word, esi = k, 返回值 rax
; ---------------------------------------------------------------
t3306_atmost:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32                 ; last[5]
    test    esi, esi
    js      .zero
    lea     r8, [rel vowel_map3306]
    mov     dword [rsp], -1
    mov     dword [rsp + 4], -1
    mov     dword [rsp + 8], -1
    mov     dword [rsp + 12], -1
    mov     dword [rsp + 16], -1
    xor     r12d, r12d              ; l
    xor     r13d, r13d              ; 窗口辅音数
    xor     r14d, r14d              ; r
    xor     r15d, r15d              ; 答案
.char:
    movzx   eax, byte [rdi + r14]
    test    eax, eax
    jz      .done
    movzx   ecx, byte [r8 + rax]
    cmp     ecx, 0xFF
    jne     .vowel
    inc     r13d
    jmp     .after
.vowel:
    mov     dword [rsp + rcx*4], r14d
.after:
.shrink:
    cmp     r13d, esi
    jle     .count
    movzx   eax, byte [rdi + r12]
    movzx   ecx, byte [r8 + rax]
    cmp     ecx, 0xFF
    jne     .shrink_vowel
    dec     r13d
.shrink_vowel:
    inc     r12d
    jmp     .shrink
.count:
    mov     eax, dword [rsp]
    cmp     dword [rsp + 4], eax
    cmovl   eax, dword [rsp + 4]
    cmp     dword [rsp + 8], eax
    cmovl   eax, dword [rsp + 8]
    cmp     dword [rsp + 12], eax
    cmovl   eax, dword [rsp + 12]
    cmp     dword [rsp + 16], eax
    cmovl   eax, dword [rsp + 16]
    cmp     eax, r12d
    jl      .next
    sub     eax, r12d
    inc     eax
    add     r15, rax
.next:
    inc     r14d
    jmp     .char
.done:
    mov     rax, r15
    jmp     .ret
.zero:
    xor     eax, eax
.ret:
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
