; LeetCode 1858. Longest Word With All Prefixes
; char *longestWord(char **words, int wordsSize)
; 先按（长度升序，字典序升序）排序。按顺序处理每个单词：
; 长度 1 的单词一定合法；其它单词只需检查去掉最后一个字符后的前缀
; 是否是已经标记为合法的单词。排序后同长度的单词连续，二分定位前缀块。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, 返回值 rax

default rel

section .bss
lw_valid:
    resb 1000
lw_buffer:
    resb 64
align 4
lw_bestlen:
    resd 1
lw_bestptr:
    resq 1

section .text
global longestWord
longestWord:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; words
    mov     r13d, esi               ; wordsSize

    ; 插入排序：长度升序，长度相同按字典序升序
    mov     r14d, 1
.ins_outer:
    cmp     r14d, r13d
    jge     .sorted
    mov     r15, qword [r12 + r14*8] ; key
    lea     ebx, [r14 - 1]
.ins_inner:
    test    ebx, ebx
    js      .ins_place
    mov     rdi, qword [r12 + rbx*8]
    mov     rsi, r15
    call    .cmp
    test    eax, eax
    jle     .ins_place
    mov     rax, qword [r12 + rbx*8]
    mov     qword [r12 + rbx*8 + 8], rax
    dec     ebx
    jmp     .ins_inner
.ins_place:
    lea     eax, [rbx + 1]
    mov     qword [r12 + rax*8], r15
    inc     r14d
    jmp     .ins_outer

.sorted:
    lea     rdi, [rel lw_valid]
    xor     eax, eax
    mov     rcx, r13
    rep     stosb
    mov     dword [rel lw_bestlen], 0
    mov     qword [rel lw_bestptr], 0
    lea     r8, [rel lw_valid]
    xor     r14d, r14d
.val_loop:
    cmp     r14d, r13d
    jge     .finish
    mov     r15, qword [r12 + r14*8]

    xor     ecx, ecx                ; 当前单词长度
.vlen:
    cmp     byte [r15 + rcx], 0
    je      .vlen_done
    inc     ecx
    jmp     .vlen
.vlen_done:
    cmp     ecx, 1
    je      .single
    lea     ebx, [rcx - 1]          ; 前缀长度 L

    ; 二分查找长度为 L 的单词块起点
    xor     r9d, r9d
    mov     r10d, r13d
.bs:
    cmp     r9d, r10d
    jge     .bs_done
    lea     r11d, [r9 + r10]
    shr     r11d, 1
    mov     rsi, qword [r12 + r11*8]
    xor     edx, edx
.mlen:
    cmp     byte [rsi + rdx], 0
    je      .mlen_done
    inc     edx
    jmp     .mlen
.mlen_done:
    cmp     edx, ebx
    jl      .bs_right
    mov     r10d, r11d
    jmp     .bs
.bs_right:
    lea     r9d, [r11 + 1]
    jmp     .bs

.bs_done:
.scan_block:
    cmp     r9d, r13d
    jge     .next_word
    mov     rsi, qword [r12 + r9*8]
    cmp     byte [rsi + rbx], 0     ; 长度必须恰好为 L
    jne     .next_word
    cmp     byte [r8 + r9], 0       ; 前缀本身必须合法
    je      .blk_next
    xor     edx, edx
.cmp_pref:
    cmp     edx, ebx
    jge     .valid
    mov     al, byte [rsi + rdx]
    cmp     al, byte [r15 + rdx]
    jne     .blk_next
    inc     edx
    jmp     .cmp_pref
.blk_next:
    inc     r9d
    jmp     .scan_block

.single:
    mov     byte [r8 + r14], 1
    jmp     .update
.valid:
    mov     byte [r8 + r14], 1
.update:
    cmp     dword [rel lw_bestlen], ecx
    jge     .next_word
    mov     dword [rel lw_bestlen], ecx
    mov     qword [rel lw_bestptr], r15
.next_word:
    inc     r14d
    jmp     .val_loop

.finish:
    lea     rdi, [rel lw_buffer]
    mov     rax, qword [rel lw_bestptr]
    test    rax, rax
    jz      .empty
    xor     ecx, ecx
.copy:
    mov     dl, byte [rax + rcx]
    mov     byte [rdi + rcx], dl
    test    dl, dl
    jz      .retbuf
    inc     ecx
    jmp     .copy
.empty:
    mov     byte [rdi], 0
.retbuf:
    mov     rax, rdi
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

; 比较字符串：先比长度，再比字典序。rdi = a, rsi = b -> eax
.cmp:
    xor     ecx, ecx
.cmp_la:
    cmp     byte [rdi + rcx], 0
    je      .cmp_la_done
    inc     ecx
    jmp     .cmp_la
.cmp_la_done:
    xor     edx, edx
.cmp_lb:
    cmp     byte [rsi + rdx], 0
    je      .cmp_lb_done
    inc     edx
    jmp     .cmp_lb
.cmp_lb_done:
    cmp     ecx, edx
    jl      .cmp_less
    jg      .cmp_greater
    xor     r8d, r8d
.cmp_lex:
    cmp     r8d, ecx
    jge     .cmp_equal
    mov     al, byte [rdi + r8]
    mov     r9b, byte [rsi + r8]
    cmp     al, r9b
    jb      .cmp_less
    ja      .cmp_greater
    inc     r8d
    jmp     .cmp_lex
.cmp_less:
    mov     eax, -1
    ret
.cmp_greater:
    mov     eax, 1
    ret
.cmp_equal:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
