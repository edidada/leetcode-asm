; LeetCode 2451. Odd String Difference
; char *oddString(char **words, int wordsSize)
; 比较相邻字符差分的签名：找出与其他单词签名都不同的那个单词。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 rax

default rel

section .bss
align 8
ow_buf:
    resb 256

section .text
; rdi = 单词 a, rsi = 单词 b, edx = 长度 -> eax = 1 表示差分签名不同
ow_sigdiff:
    xor     ecx, ecx
.loop:
    lea     eax, [rdx - 1]
    cmp     ecx, eax
    jge     .same
    movzx   eax, byte [rdi + rcx + 1]
    movzx   r8d, byte [rdi + rcx]
    sub     eax, r8d
    movzx   r9d, byte [rsi + rcx + 1]
    movzx   r8d, byte [rsi + rcx]
    sub     r9d, r8d
    cmp     eax, r9d
    jne     .diff
    inc     ecx
    jmp     .loop
.same:
    xor     eax, eax
    ret
.diff:
    mov     eax, 1
    ret

global oddString
oddString:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi                ; words
    mov     ebp, esi                ; wordsSize
    mov     r12, qword [rbx]        ; words[0]

    ; 求单词长度（所有单词等长）
    xor     r13d, r13d
.len:
    cmp     byte [r12 + r13], 0
    je      .len_done
    inc     r13d
    jmp     .len
.len_done:
    ; 找第一个与 words[0] 签名不同的单词
    mov     r14d, 1
.find_j:
    cmp     r14d, ebp
    jge     .no_j
    mov     rdi, r12
    mov     rsi, qword [rbx + r14 * 8]
    mov     edx, r13d
    call    ow_sigdiff
    test    eax, eax
    jnz     .found_j
    inc     r14d
    jmp     .find_j

.found_j:
    ; 若还有其他单词与 words[0] 签名相同，则 words[j] 是唯一的；否则 words[0] 是唯一的
    mov     r15d, 1
.find_k:
    cmp     r15d, ebp
    jge     .choose_zero
    cmp     r15d, r14d
    je      .k_next
    mov     rdi, r12
    mov     rsi, qword [rbx + r15 * 8]
    mov     edx, r13d
    call    ow_sigdiff
    test    eax, eax
    jz      .choose_j
.k_next:
    inc     r15d
    jmp     .find_k

.choose_zero:
    mov     rax, r12
    jmp     .copy
.choose_j:
    mov     rax, qword [rbx + r14 * 8]
    jmp     .copy
.no_j:
    mov     rax, r12

.copy:
    lea     rdi, [rel ow_buf]
    xor     ecx, ecx
.copy_loop:
    mov     dl, byte [rax + rcx]
    mov     byte [rdi + rcx], dl
    test    dl, dl
    jz      .copy_done
    inc     ecx
    jmp     .copy_loop
.copy_done:
    mov     rax, rdi
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
