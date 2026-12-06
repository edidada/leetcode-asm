; LeetCode 1647. Minimum Deletions to Make Character Frequencies Unique
; int minDeletions(char *s)
; 统计每个字符的出现次数，再让每个频次互不相同：
; 若当前频次已被占用，就不断减一并累计删除次数。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .bss
align 4
md_counts:
    resd 26
md_used:
    resb 100001

section .text
global minDeletions
minDeletions:
    mov     r10, rdi                ; 保存字符串指针
    lea     r8, [rel md_counts]
    lea     r9, [rel md_used]

    ; 清零计数数组与频次占用表
    mov     rdi, r8
    xor     eax, eax
    mov     ecx, 26
    rep stosd
    mov     rdi, r9
    mov     ecx, 100001
    rep stosb
    mov     rdi, r10

    ; 统计频次
.char:
    movzx   eax, byte [rdi]
    test    eax, eax
    jz      .process
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     rdi
    jmp     .char

.process:
    xor     r10d, r10d              ; 删除次数
    xor     ecx, ecx                ; 字符
.next_char:
    cmp     ecx, 26
    jge     .done
    mov     edx, [r8 + rcx*4]       ; 当前频次
.reduce:
    test    edx, edx
    jz      .mark
    cmp     byte [r9 + rdx], 0
    je      .mark
    dec     edx
    inc     r10d
    jmp     .reduce
.mark:
    test    edx, edx
    jz      .skip_mark
    mov     byte [r9 + rdx], 1
.skip_mark:
    inc     ecx
    jmp     .next_char

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
