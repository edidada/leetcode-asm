; LeetCode 2135. Count Words Obtained After Adding a Letter
; int wordCount(char **startWords, int startWordsSize,
;               char **targetWords, int targetWordsSize)
; 把每个单词转成 26 位字母掩码。startWords 的掩码放入哈希表；
; 对每个 target 尝试去掉任意一个字母，若结果在表中则计数。

default rel

%define HASH_SIZE 262144

section .bss
align 8
mask_table:
    resq HASH_SIZE

section .text

; 内部函数：计算字符串的 26 位掩码
; rdi = 字符串，返回 eax = 掩码
word_mask:
    xor     eax, eax
.loop:
    movzx   ecx, byte [rdi]
    test    cl, cl
    jz      .done
    sub     ecx, 'a'
    bts     eax, ecx
    inc     rdi
    jmp     .loop
.done:
    ret

global wordCount
wordCount:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; startWords
    mov     r13d, esi               ; startWordsSize
    mov     r14, rdx                ; targetWords
    mov     r15d, ecx               ; targetWordsSize

    ; 清空哈希表
    lea     rdi, [rel mask_table]
    xor     eax, eax
    mov     ecx, HASH_SIZE
    rep stosq

    ; 插入所有 start 掩码
    xor     ebx, ebx
.insert_loop:
    cmp     ebx, r13d
    jge     .insert_done
    mov     rdi, qword [r12 + rbx*8]
    call    word_mask
    mov     r8, rax                 ; 掩码

    mov     rdx, rax
    mov     rcx, 0x9E3779B97F4A7C15
    imul    rdx, rcx
    shr     rdx, 46                 ; 18 位哈希值
    lea     r9, [rel mask_table]

.probe:
    mov     rcx, qword [r9 + rdx*8]
    test    rcx, rcx
    jz      .place
    lea     rsi, [r8 + 1]
    cmp     rcx, rsi
    je      .next_word
    inc     rdx
    and     rdx, HASH_SIZE - 1
    jmp     .probe

.place:
    lea     rsi, [r8 + 1]
    mov     qword [r9 + rdx*8], rsi

.next_word:
    inc     ebx
    jmp     .insert_loop

.insert_done:
    xor     ebx, ebx                ; target 下标
    xor     r13d, r13d              ; 答案

.target_loop:
    cmp     ebx, r15d
    jge     .target_done
    mov     rdi, qword [r14 + rbx*8]
    call    word_mask
    mov     r8d, eax                ; target 掩码
    mov     r10d, eax               ; 待尝试删除的位

.bit_loop:
    test    r10d, r10d
    jz      .next_target
    bsf     ecx, r10d
    btr     r10d, ecx
    mov     eax, r8d
    btr     eax, ecx                ; 去掉一个字母后的掩码

    mov     rdx, rax
    mov     rcx, 0x9E3779B97F4A7C15
    imul    rdx, rcx
    shr     rdx, 46
    lea     r9, [rel mask_table]

.query:
    mov     rcx, qword [r9 + rdx*8]
    test    rcx, rcx
    jz      .query_miss
    lea     rsi, [rax + 1]
    cmp     rcx, rsi
    je      .found
    inc     rdx
    and     rdx, HASH_SIZE - 1
    jmp     .query

.query_miss:
    jmp     .bit_loop

.found:
    inc     r13d
    jmp     .next_target

.next_target:
    inc     ebx
    jmp     .target_loop

.target_done:
    mov     eax, r13d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
