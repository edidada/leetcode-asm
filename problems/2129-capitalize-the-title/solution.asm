; LeetCode 2129. Capitalize the Title
; char *capitalizeTitle(char *title)
; 原地处理每个单词：长度 <= 2 时全部小写；否则首字母大写、其余小写。
;
; System V AMD64 ABI: rdi = title, 返回值 rax = title

default rel

section .text
global capitalizeTitle
capitalizeTitle:
    mov     rax, rdi                ; 返回原字符串
    xor     ecx, ecx                ; 当前下标

.outer:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    mov     r8d, ecx                ; 单词起点

.find_end:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .have_end
    cmp     dl, ' '
    je      .have_end
    inc     ecx
    jmp     .find_end

.have_end:
    mov     r9d, ecx
    sub     r9d, r8d                ; 单词长度
    cmp     r9d, 2
    jg      .capitalize

    ; 长度 <= 2：全部转小写
    mov     r10d, r8d
.lower_short:
    cmp     r10d, ecx
    jge     .after_word
    mov     dl, byte [rdi + r10]
    cmp     dl, 'A'
    jb      .ls_next
    cmp     dl, 'Z'
    ja      .ls_next
    add     dl, 32
    mov     byte [rdi + r10], dl
.ls_next:
    inc     r10d
    jmp     .lower_short

.capitalize:
    ; 首字母转大写
    mov     dl, byte [rdi + r8]
    cmp     dl, 'a'
    jb      .first_done
    cmp     dl, 'z'
    ja      .first_done
    sub     dl, 32
    mov     byte [rdi + r8], dl
.first_done:
    lea     r10d, [r8 + 1]
.lower_rest:
    cmp     r10d, ecx
    jge     .after_word
    mov     dl, byte [rdi + r10]
    cmp     dl, 'A'
    jb      .lr_next
    cmp     dl, 'Z'
    ja      .lr_next
    add     dl, 32
    mov     byte [rdi + r10], dl
.lr_next:
    inc     r10d
    jmp     .lower_rest

.after_word:
    cmp     byte [rdi + rcx], ' '
    jne     .done
    inc     ecx                     ; 跳过空格
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
