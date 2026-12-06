; LeetCode 1733. Minimum Number of People to Teach
; int minimumTeachings(int n, int **languages, int languagesSize,
;                      int *languagesColSize, int **friendships,
;                      int friendshipsSize, int *friendshipsColSize)
; 找出所有无法交流的人，然后尝试教他们每一种语言，取需要教的人数最小值。
; 每个人的语言集合用 8 个 64 位字表示（n <= 500）。
;
; System V AMD64 ABI:
;   rdi = n, rsi = languages, rdx = languagesSize, rcx = languagesColSize,
;   r8 = friendships, r9 = friendshipsSize, [rsp+8] = friendshipsColSize

default rel

section .bss
align 8
mt_bits:
    resq 4000                       ; 500 人 × 8 个字
mt_need:
    resb 512

section .text
global minimumTeachings
minimumTeachings:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r10d, edi               ; n（语言数量）
    mov     r11, rsi                ; languages
    mov     rbp, rcx                ; languagesColSize
    mov     r14d, edx               ; languagesSize（人数）
    mov     r12, r8                 ; friendships
    mov     r13d, r9d               ; friendshipsSize
    lea     r15, [rel mt_bits]
    lea     rbx, [rel mt_need]

    ; 清零语言位集与 need 数组
    mov     rdi, r15
    xor     eax, eax
    mov     ecx, 4000
    rep stosq
    mov     rdi, rbx
    mov     ecx, 512
    rep stosb

    ; 标记每个人会说的语言
    xor     ecx, ecx
.person:
    cmp     ecx, r14d
    jge     .friends
    mov     rdi, [r11 + rcx*8]
    mov     edx, [rbp + rcx*4]
    xor     esi, esi
    mov     r8, rcx
    shl     r8, 6
    add     r8, r15
.lang:
    cmp     esi, edx
    jge     .next_person
    mov     eax, [rdi + rsi*4]
    mov     r9d, eax
    shr     r9d, 6
    and     eax, 63
    bts     qword [r8 + r9*8], rax
    inc     esi
    jmp     .lang
.next_person:
    inc     ecx
    jmp     .person

    ; 找出无法交流的人（friendships 中的下标从 1 开始）
.friends:
    xor     ecx, ecx
.f_loop:
    cmp     ecx, r13d
    jge     .try_lang
    mov     rdx, [r12 + rcx*8]
    mov     eax, [rdx]
    mov     edx, [rdx + 4]
    dec     eax
    dec     edx

    mov     r8, rax
    shl     r8, 6
    add     r8, r15
    mov     r9, rdx
    shl     r9, 6
    add     r9, r15

    xor     esi, esi
.common:
    cmp     esi, 8
    jge     .no_common
    mov     rdi, [r8 + rsi*8]
    and     rdi, [r9 + rsi*8]
    jnz     .has_common
    inc     esi
    jmp     .common

.no_common:
    mov     byte [rbx + rax], 1
    mov     byte [rbx + rdx], 1
.has_common:
    inc     ecx
    jmp     .f_loop

.try_lang:
    mov     r11d, 0x7fffffff        ; best
    mov     ecx, 1                  ; 语言
.lang_loop:
    cmp     ecx, r10d
    jg      .done
    xor     esi, esi                ; 需要教的人数
    xor     edx, edx                ; 人
.person_loop:
    cmp     edx, r14d
    jge     .lang_end
    cmp     byte [rbx + rdx], 0
    je      .p_next
    mov     rax, rdx
    shl     rax, 6
    add     rax, r15
    mov     edi, ecx
    shr     edi, 6
    mov     r9d, ecx
    and     r9d, 63
    bt      qword [rax + rdi*8], r9
    jc      .p_next
    inc     esi
.p_next:
    inc     edx
    jmp     .person_loop
.lang_end:
    cmp     esi, r11d
    jge     .l_next
    mov     r11d, esi
.l_next:
    inc     ecx
    jmp     .lang_loop

.done:
    mov     eax, r11d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
