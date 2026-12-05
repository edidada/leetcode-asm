; LeetCode 2309. Greatest English Letter in Upper and Lower Case
; char *greatestLetter(char *s)
; 用两个位图记录出现过的大写和小写字母，从 'Z' 向下找同时出现的最大字母。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
greatest_buffer:
    resb 2

section .text
global greatestLetter
greatestLetter:
    lea     r8, [rel greatest_buffer]
    mov     byte [r8], 0
    mov     byte [r8 + 1], 0
    xor     r9d, r9d                ; 小写字母位图
    xor     r10d, r10d              ; 大写字母位图
    xor     ecx, ecx

.loop:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .search
    cmp     al, 'a'
    jb      .try_upper
    cmp     al, 'z'
    ja      .next
    movzx   edx, al
    sub     edx, 'a'
    bts     r9, rdx                 ; 标记小写字母
    jmp     .next

.try_upper:
    cmp     al, 'A'
    jb      .next
    cmp     al, 'Z'
    ja      .next
    movzx   edx, al
    sub     edx, 'A'
    bts     r10, rdx                ; 标记大写字母
.next:
    inc     ecx
    jmp     .loop

.search:
    mov     ecx, 25                 ; 从 'Z' 向下搜索
.sloop:
    cmp     ecx, 0
    jl      .none
    bt      r9, rcx
    jnc     .snext
    bt      r10, rcx
    jnc     .snext
    add     cl, 'A'                 ; 找到同时出现的大写/小写字母
    mov     byte [r8], cl
    mov     byte [r8 + 1], 0
    jmp     .ret
.snext:
    dec     ecx
    jmp     .sloop

.none:
    mov     byte [r8], 0
    mov     byte [r8 + 1], 0
.ret:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
