; LeetCode 819. Most Common Word
; char *mostCommonWord(char *paragraph, char **banned, int bannedSize)
; 把段落的单词统一转成小写（过滤标点）收集成词表，再统计非禁用词的出现次数，取次数最多者。
;
; System V AMD64 ABI: rdi = paragraph, rsi = banned, edx = bannedSize

default rel

%define MAXW 600

section .bss
align 8
mc_ptrs: resq MAXW
mc_n:    resd 1
mc_pool: resb 8000

section .text
global mostCommonWord
mostCommonWord:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; paragraph
    mov     r13, rsi                ; banned
    mov     r14d, edx               ; bannedSize
    lea     r15, [rel mc_ptrs]
    lea     rbx, [rel mc_pool]
    xor     r11d, r11d              ; 词数

.parse:
    movzx   eax, byte [r12]
    test    eax, eax
    jz      .parseend
    ; 是否为字母
    cmp     eax, 'a'
    jb      .maybeupper
    cmp     eax, 'z'
    jbe     .wordstart
    jmp     .skipchar
.maybeupper:
    cmp     eax, 'A'
    jb      .skipchar
    cmp     eax, 'Z'
    ja      .skipchar
.wordstart:
    mov     r8, rbx                 ; 本词在池中的起点
    mov     r9, rbx                 ; 写入位置
.copyword:
    movzx   eax, byte [r12]
    test    eax, eax
    jz      .wordend
    cmp     eax, 'a'
    jb      .cupper
    cmp     eax, 'z'
    jbe     .cstore
    jmp     .wordend
.cupper:
    cmp     eax, 'A'
    jb      .wordend
    cmp     eax, 'Z'
    ja      .wordend
    add     eax, 32                 ; 转小写
.cstore:
    mov     [r9], al
    inc     r9
    inc     r12
    jmp     .copyword
.wordend:
    mov     byte [r9], 0
    lea     rax, [r9 + 1]
    mov     rbx, rax
    movsxd  rax, r11d
    mov     [r15 + rax*8], r8
    inc     r11d
    jmp     .parse
.skipchar:
    inc     r12
    jmp     .parse
.parseend:
    ; 统计
    xor     ebp, ebp                ; i
    xor     r10d, r10d              ; 最优出现次数
    xor     r9, r9                  ; 最优词指针
.outer:
    cmp     ebp, r11d
    jge     .done
    movsxd  rax, ebp
    mov     rsi, [r15 + rax*8]      ; 候选词
    ; 是否被禁用
    xor     ecx, ecx
.banloop:
    cmp     ecx, r14d
    jge     .notbanned
    movsxd  rax, ecx
    mov     rdi, [r13 + rax*8]
    push    rsi
    call    zstrcmp
    pop     rsi
    test    eax, eax
    jnz     .nextword
    inc     ecx
    jmp     .banloop
.notbanned:
    ; 统计出现次数
    xor     r8d, r8d                ; 次数
    xor     ecx, ecx
.cnt:
    cmp     ecx, r11d
    jge     .cntdone
    movsxd  rax, ecx
    mov     rdi, [r15 + rax*8]
    push    rsi
    call    zstrcmp
    pop     rsi
    test    eax, eax
    jz      .cntnext
    inc     r8d
.cntnext:
    inc     ecx
    jmp     .cnt
.cntdone:
    cmp     r8d, r10d
    jle     .nextword
    mov     r10d, r8d
    mov     r9, rsi
.nextword:
    inc     ebp
    jmp     .outer
.done:
    mov     rax, r9
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

; zstrcmp：rsi 与 rdi 比较，相等返回 1，否则 0（只破坏 eax/edx/rsi/rdi）
zstrcmp:
.zc:
    movzx   eax, byte [rsi]
    movzx   edx, byte [rdi]
    cmp     eax, edx
    jne     .zno
    test    eax, eax
    jz      .zyes
    inc     rsi
    inc     rdi
    jmp     .zc
.zyes:
    mov     eax, 1
    ret
.zno:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits