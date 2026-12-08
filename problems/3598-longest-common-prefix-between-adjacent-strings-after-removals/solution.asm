; LeetCode 3598. Longest Common Prefix Between Adjacent Strings After Removals
; int *longestCommonPrefix(char **words, int wordsSize, int *returnSize)
; 先预处理相邻字符串的 LCP，再用前缀/后缀最大值回答每次删除。
; 删除 i 后，候选答案来自：
;   1) 原数组中 i 左侧的相邻对（前缀最大值）
;   2) 原数组中 i 右侧的相邻对（后缀最大值）
;   3) 新的相邻对 (i-1, i+1)
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = returnSize

default rel

section .bss
align 8
lcp:    resd 100005
pre:    resd 100005
suf:    resd 100005
out:    resd 100005

section .text
global longestCommonPrefix
longestCommonPrefix:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi                ; words
    mov     r12d, esi               ; n
    mov     r13, rdx                ; returnSize
    lea     r14, [rel lcp]
    lea     r15, [rel pre]
    lea     rbp, [rel suf]

    mov     r9d, r12d
    dec     r9d                     ; n - 1

    ; lcp[i] = LCP(words[i], words[i+1])
    xor     ecx, ecx
.lcp_loop:
    cmp     ecx, r9d
    jge     .lcp_done
    mov     rsi, [rbx + rcx*8]
    lea     eax, [rcx + 1]
    mov     rdi, [rbx + rax*8]
    xor     edx, edx
.char_loop:
    mov     al, [rsi + rdx]
    mov     r8b, [rdi + rdx]
    cmp     al, r8b
    jne     .char_done
    test    al, al
    je      .char_done
    inc     edx
    jmp     .char_loop
.char_done:
    mov     [r14 + rcx*4], edx
    inc     ecx
    jmp     .lcp_loop
.lcp_done:

    ; pre[i] = max(lcp[0..i])，越界位置按 0 处理
    xor     ecx, ecx
    xor     eax, eax
.pre_loop:
    cmp     ecx, r12d
    jge     .pre_done
    xor     edx, edx
    cmp     ecx, r9d
    jge     .pre_cmp
    mov     edx, [r14 + rcx*4]
.pre_cmp:
    cmp     edx, eax
    jle     .pre_store
    mov     eax, edx
.pre_store:
    mov     [r15 + rcx*4], eax
    inc     ecx
    jmp     .pre_loop
.pre_done:

    ; suf[i] = max(lcp[i..n-2])
    mov     ecx, r12d
    dec     ecx
    xor     eax, eax
.suf_loop:
    test    ecx, ecx
    js      .suf_done
    xor     edx, edx
    cmp     ecx, r9d
    jge     .suf_cmp
    mov     edx, [r14 + rcx*4]
.suf_cmp:
    cmp     edx, eax
    jle     .suf_store
    mov     eax, edx
.suf_store:
    mov     [rbp + rcx*4], eax
    dec     ecx
    jmp     .suf_loop
.suf_done:

    lea     r8, [rel out]
    xor     ecx, ecx
.res_loop:
    cmp     ecx, r12d
    jge     .res_done

    xor     eax, eax                ; best = 0
    ; 左侧相邻对: pre[i-2]
    lea     edx, [rcx - 2]
    test    edx, edx
    js      .no_pre
    mov     eax, [r15 + rdx*4]
.no_pre:
    ; 右侧相邻对: suf[i+1]
    lea     edx, [rcx + 1]
    cmp     edx, r9d
    jg      .no_suf
    mov     r10d, [rbp + rdx*4]
    cmp     r10d, eax
    jle     .no_suf
    mov     eax, r10d
.no_suf:
    ; 新相邻对 words[i-1] 与 words[i+1]
    test    ecx, ecx
    jz      .store
    lea     edx, [rcx + 1]
    cmp     edx, r9d
    jge     .store
    mov     rsi, [rbx + rcx*8 - 8]
    mov     rdi, [rbx + rdx*8]
    xor     edx, edx
.cross_loop:
    mov     r10b, [rsi + rdx]
    mov     r11b, [rdi + rdx]
    cmp     r10b, r11b
    jne     .cross_done
    test    r10b, r10b
    je      .cross_done
    inc     edx
    jmp     .cross_loop
.cross_done:
    cmp     edx, eax
    jle     .store
    mov     eax, edx
.store:
    mov     [r8 + rcx*4], eax
    inc     ecx
    jmp     .res_loop
.res_done:
    mov     [r13], r12d
    mov     rax, r8

    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
