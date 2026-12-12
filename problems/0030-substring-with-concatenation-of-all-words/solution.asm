; LeetCode 30. Substring with Concatenation of All Words
; int *findSubstring(char *s, char **words, int wordsSize, int *returnSize)
;
; 令 L = words[0] 长度、need = L * wordsSize。逐个起点 i 检查窗口 s[i, i+need)：
; 依次切出 wordsSize 段长度 L 的子串，在 words 里找一段未被占用的相同词并标记，
; 全部命中就记录 i。used[] 与结果数组都在 .bss。
;
; 复杂度 O(n · wordsSize · L)，结果按 i 升序。
;
; System V AMD64 ABI: rdi = s, rsi = words, edx = wordsSize, rcx = returnSize

default rel

%define MAXW 5000
%define MAXOUT 8192

section .bss
align 8
fw_used: resb MAXW
fw_out:  resd MAXOUT
fw_cnt:  resd 1

section .text

global findSubstring
findSubstring:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 32

    mov     r12, rdi                ; s
    mov     r13, rsi                ; words
    mov     r14d, edx               ; wordsSize
    mov     r15, rcx                ; returnSize
    mov     dword [rel fw_cnt], 0
    mov     dword [rel fw_out], 0

    test    r14d, r14d
    jz      .no_result

    mov     rax, [r13]              ; words[0]
    xor     ecx, ecx
.lenw:
    cmp     byte [rax + rcx], 0
    je      .lenw_done
    inc     ecx
    jmp     .lenw
.lenw_done:
    mov     [rsp], ecx              ; L
    test    ecx, ecx
    jz      .no_result

    xor     eax, eax                ; n
.lens:
    cmp     byte [r12 + rax], 0
    je      .lens_done
    inc     eax
    jmp     .lens
.lens_done:
    mov     [rsp + 4], eax          ; n

    mov     edx, r14d
    imul    edx, ecx                ; need = L * wordsSize
    cmp     eax, edx
    jl      .no_result
    mov     [rsp + 8], edx

    xor     r8d, r8d                ; i
.i_loop:
    mov     eax, [rsp + 4]
    sub     eax, [rsp + 8]
    cmp     r8d, eax
    jg      .finish

    lea     rdi, [rel fw_used]
    xor     eax, eax
    mov     ecx, r14d
    rep stosb

    xor     r9d, r9d                ; t
.t_loop:
    cmp     r9d, r14d
    jge     .hit
    mov     eax, [rsp]
    imul    eax, r9d
    add     eax, r8d                ; pos
    mov     [rsp + 12], eax
    xor     r10d, r10d              ; 在 words 中查找
.w_loop:
    cmp     r10d, r14d
    jge     .miss
    lea     rax, [rel fw_used]
    movsxd  rcx, r10d
    cmp     byte [rax + rcx], 0
    jne     .w_next
    mov     rax, [r13 + rcx*8]      ; words[w]
    movsxd  rcx, dword [rsp + 12]
    xor     edx, edx
.cmp:
    cmp     edx, [rsp]
    jge     .matched
    movsxd  rdi, edx
    add     rdi, rcx                ; pos + k
    movzx   esi, byte [r12 + rdi]
    movsxd  rdi, edx
    cmp     sil, [rax + rdi]
    jne     .w_next
    inc     edx
    jmp     .cmp
.matched:
    lea     rax, [rel fw_used]
    movsxd  rcx, r10d
    mov     byte [rax + rcx], 1
    inc     r9d
    jmp     .t_loop
.w_next:
    inc     r10d
    jmp     .w_loop
.miss:
    inc     r8d
    jmp     .i_loop

.hit:
    mov     eax, [rel fw_cnt]
    lea     rcx, [rel fw_out]
    movsxd  rdx, eax
    mov     [rcx + rdx*4], r8d
    inc     eax
    mov     [rel fw_cnt], eax
    inc     r8d
    jmp     .i_loop

.finish:
    mov     eax, [rel fw_cnt]
    mov     [r15], eax
    lea     rax, [rel fw_out]
    jmp     .done

.no_result:
    mov     dword [r15], 0
    lea     rax, [rel fw_out]

.done:
    add     rsp, 32
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
