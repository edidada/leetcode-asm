; LeetCode 1002. Find Common Characters
; char **commonChars(char **words, int wordsSize, int *returnSize)
; 对每个字母取所有单词中出现次数的最小值，再按次数展开成单字符字符串数组。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = returnSize

default rel

section .bss
align 8
cc_min:     resd 26
cc_cnt:     resd 26
cc_chars:   resb 52
cc_ptrs:    resq 26

section .text
global commonChars
commonChars:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; n
    mov     r14, rdx                ; returnSize

    lea     rbx, [rel cc_min]
    xor     ecx, ecx
.initmin:
    cmp     ecx, 26
    jge     .wordloop
    movsxd  rax, ecx
    mov     dword [rbx + rax*4], 100
    inc     ecx
    jmp     .initmin

.wordloop:
    xor     r15d, r15d              ; 单词下标
.eachword:
    cmp     r15d, r13d
    jge     .build
    lea     rdi, [rel cc_cnt]
    xor     ecx, ecx
.zerocnt:
    cmp     ecx, 26
    jge     .count
    movsxd  rax, ecx
    mov     dword [rdi + rax*4], 0
    inc     ecx
    jmp     .zerocnt
.count:
    movsxd  rax, r15d
    mov     rsi, [r12 + rax*8]
    xor     ecx, ecx
.countloop:
    movzx   eax, byte [rsi + rcx]
    test    eax, eax
    jz      .merge
    sub     eax, 97
    movsxd  rdx, eax
    inc     dword [rdi + rdx*4]
    inc     ecx
    jmp     .countloop
.merge:
    xor     ecx, ecx
.mergeloop:
    cmp     ecx, 26
    jge     .nextword
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    cmp     edx, [rbx + rax*4]
    jge     .mergenext
    mov     [rbx + rax*4], edx
.mergenext:
    inc     ecx
    jmp     .mergeloop
.nextword:
    inc     r15d
    jmp     .eachword

.build:
    lea     rsi, [rel cc_chars]
    lea     rdi, [rel cc_ptrs]
    xor     r8d, r8d                ; 结果个数
    xor     ecx, ecx
.buildloop:
    cmp     ecx, 26
    jge     .done
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    test    edx, edx
    jle     .buildnext
    mov     r9d, edx
.expand:
    movsxd  rax, r8d
    lea     r10, [rsi + rax*2]
    movsxd  r11, ecx
    add     r11d, 97
    mov     [r10], r11b
    mov     byte [r10 + 1], 0
    mov     [rdi + rax*8], r10
    inc     r8d
    dec     r9d
    jnz     .expand
.buildnext:
    inc     ecx
    jmp     .buildloop

.done:
    mov     [r14], r8d
    mov     rax, rdi
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits