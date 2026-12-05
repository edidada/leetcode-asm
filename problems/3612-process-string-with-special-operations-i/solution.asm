; LeetCode 3612. Process String with Special Operations I
; char *processStr(char *s)
; 直接模拟：字母追加，'*' 删除末尾，'#' 复制当前串，'%' 反转当前串。
;
; System V AMD64 ABI: rdi = s

default rel

section .bss
align 1
process_str_buffer:
    resb 1048576

section .text
global processStr
processStr:
    lea     r8, [rel process_str_buffer]
    xor     r9d, r9d                ; current length
    xor     ecx, ecx                ; input index

.loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .done
    cmp     al, '*'
    je      .star
    cmp     al, '#'
    je      .hash
    cmp     al, '%'
    je      .percent

    mov     byte [r8 + r9], al      ; ordinary letter
    inc     r9d
    jmp     .next

.star:
    test    r9d, r9d
    jz      .next
    dec     r9d
    jmp     .next

.hash:
    xor     edx, edx
.hash_copy:
    cmp     edx, r9d
    jge     .hash_done
    mov     al, byte [r8 + rdx]
    mov     r10d, r9d
    add     r10d, edx
    mov     byte [r8 + r10], al
    inc     edx
    jmp     .hash_copy
.hash_done:
    add     r9d, r9d
    jmp     .next

.percent:
    xor     edx, edx
    mov     r10d, r9d
    dec     r10d
.reverse_loop:
    cmp     edx, r10d
    jge     .next
    mov     al, byte [r8 + rdx]
    mov     r11b, byte [r8 + r10]
    mov     byte [r8 + rdx], r11b
    mov     byte [r8 + r10], al
    inc     edx
    dec     r10d
    jmp     .reverse_loop

.next:
    inc     ecx
    jmp     .loop

.done:
    mov     byte [r8 + r9], 0
    lea     rax, [rel process_str_buffer]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
