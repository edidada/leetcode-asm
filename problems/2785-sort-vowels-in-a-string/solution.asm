; LeetCode 2785. Sort Vowels in a String
; char *sortVowels(char *s)
; 收集所有元音，按 ASCII 升序排序后按原位置写回，辅音保持不动。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 8
sv_buf:  resb 10005
sv_vow:  resb 10005

section .text
global sortVowels
sortVowels:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    lea     rbx, [rel sv_buf]
    lea     rbp, [rel sv_vow]
    xor     r13d, r13d              ; 元音个数
    xor     ecx, ecx                ; 下标

    ; 拷贝字符串并收集元音
.collect:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .collected
    movsxd  rdx, ecx
    mov     [rbx + rdx], al
    ; 是否元音
    cmp     eax, 'a'
    je      .vowel
    cmp     eax, 'e'
    je      .vowel
    cmp     eax, 'i'
    je      .vowel
    cmp     eax, 'o'
    je      .vowel
    cmp     eax, 'u'
    je      .vowel
    cmp     eax, 'A'
    je      .vowel
    cmp     eax, 'E'
    je      .vowel
    cmp     eax, 'I'
    je      .vowel
    cmp     eax, 'O'
    je      .vowel
    cmp     eax, 'U'
    je      .vowel
    jmp     .nextchar
.vowel:
    movsxd  rdx, r13d
    mov     [rbp + rdx], al
    inc     r13d
.nextchar:
    inc     ecx
    jmp     .collect

.collected:
    movsxd  rax, ecx
    mov     byte [rbx + rax], 0

    ; 插入排序元音
    mov     r14d, 1
.sortout:
    cmp     r14d, r13d
    jge     .rewrite
    movsxd  rax, r14d
    movzx   r15d, byte [rbp + rax]  ; 待插入值
    mov     ecx, r14d               ; 位置
.shift:
    test    ecx, ecx
    jle     .place
    movsxd  rax, ecx
    movzx   edx, byte [rbp + rax - 1]
    cmp     edx, r15d
    jle     .place
    mov     [rbp + rax], dl
    dec     ecx
    jmp     .shift
.place:
    movsxd  rax, ecx
    mov     [rbp + rax], r15b
    inc     r14d
    jmp     .sortout

.rewrite:
    xor     r14d, r14d              ; 元音写回下标
    xor     ecx, ecx
.rew:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .done
    ; 原字符是否元音
    cmp     eax, 'a'
    je      .put
    cmp     eax, 'e'
    je      .put
    cmp     eax, 'i'
    je      .put
    cmp     eax, 'o'
    je      .put
    cmp     eax, 'u'
    je      .put
    cmp     eax, 'A'
    je      .put
    cmp     eax, 'E'
    je      .put
    cmp     eax, 'I'
    je      .put
    cmp     eax, 'O'
    je      .put
    cmp     eax, 'U'
    je      .put
    jmp     .skip
.put:
    movsxd  rax, r14d
    movzx   edx, byte [rbp + rax]
    movsxd  rax, ecx
    mov     [rbx + rax], dl
    inc     r14d
.skip:
    inc     ecx
    jmp     .rew
.done:
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits