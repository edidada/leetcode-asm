; LeetCode 1408. String Matching in an Array
; char **stringMatching(char **words, int wordsSize, int *returnSize)
; 双重循环：如果 words[i] 是 words[j] (j != i) 的子串就收集 words[i]。
;
; System V AMD64 ABI: rdi = words, esi = n, rdx = returnSize

default rel

section .bss
align 8
sm_out:  resq 105

section .text
global stringMatching
stringMatching:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; n
    mov     r14, rdx                ; returnSize
    lea     rbx, [rel sm_out]
    xor     r15d, r15d              ; 答案个数

    xor     ebp, ebp                ; i
.outer:
    cmp     ebp, r13d
    jge     .done
    movsxd  rax, ebp
    mov     r8, [r12 + rax*8]       ; words[i]

    xor     r9d, r9d                ; j
.inner:
    cmp     r9d, r13d
    jge     .nexti
    cmp     r9d, ebp
    je      .nextj
    movsxd  rax, r9d
    mov     r10, [r12 + rax*8]      ; words[j]
    ; 判断 r8 是否为 r10 的子串
    xor     ecx, ecx                ; 起点偏移
.start:
    movzx   eax, byte [r10 + rcx]
    test    eax, eax                ; 母串已到末尾
    jz      .nextj
    xor     edx, edx                ; 比较偏移
.cmpc:
    movzx   eax, byte [r8 + rdx]
    test    eax, eax
    jz      .hit                   ; 子串遍历完，命中
    movzx   r11d, byte [r10 + rcx]
    add     r11d, 0
    ; 计算 r10[rcx + rdx]，需保证不越界
    movsxd  rax, ecx
    add     rax, rdx
    movzx   r11d, byte [r10 + rax]
    test    r11d, r11d
    jz      .nextj
    movzx   eax, byte [r8 + rdx]
    cmp     eax, r11d
    jne     .nextstart
    inc     edx
    jmp     .cmpc
.nextstart:
    inc     ecx
    jmp     .start
.hit:
    movsxd  rax, r15d
    mov     [rbx + rax*8], r8
    inc     r15d
    jmp     .nexti
.nextj:
    inc     r9d
    jmp     .inner
.nexti:
    inc     ebp
    jmp     .outer
.done:
    mov     [r14], r15d
    mov     rax, rbx
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits