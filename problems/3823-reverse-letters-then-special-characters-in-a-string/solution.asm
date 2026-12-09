; LeetCode 3823. Reverse Letters Then Special Characters in a String
; char *reverseByType(char *s)
; 先在所有字母位置内做一次反转，再在所有特殊字符位置内做一次反转。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global reverseByType
reverseByType:
    push    rbx
    mov     rbx, rdi                ; 返回原指针
    ; 求长度
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len
.len_done:
    mov     r8d, ecx                ; n
    xor     r9d, r9d                ; 是否「字母类」
.phase:
    xor     ecx, ecx                ; 左
    mov     edx, r8d
    dec     edx                     ; 右
.outer:
    cmp     ecx, edx
    jge     .phase_done
.li:
    cmp     ecx, edx
    jge     .phase_done
    movzx   eax, byte [rdi + rcx]
    mov     esi, eax
    sub     esi, 97
    cmp     esi, 25
    setbe   al                      ; al = 1 表示字母
    movzx   eax, al
    cmp     eax, r9d
    je      .li_done
    inc     ecx
    jmp     .li
.li_done:
.rj:
    cmp     ecx, edx
    jge     .phase_done
    movzx   eax, byte [rdi + rdx]
    mov     esi, eax
    sub     esi, 97
    cmp     esi, 25
    setbe   al
    movzx   eax, al
    cmp     eax, r9d
    je      .rj_done
    dec     edx
    jmp     .rj
.rj_done:
    cmp     ecx, edx
    jge     .phase_done
    mov     al, byte [rdi + rcx]
    mov     ah, byte [rdi + rdx]
    mov     byte [rdi + rcx], ah
    mov     byte [rdi + rdx], al
    inc     ecx
    dec     edx
    jmp     .outer
.phase_done:
    inc     r9d                     ; 第二轮：特殊字符
    cmp     r9d, 2
    jl      .phase
    mov     rax, rbx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits