; LeetCode 1540. Can Convert String in K Moves
; bool canConvertString(char *s, char *t, int k)
; 对每个位置求需要右移的位数 d（0..25）。同一个 d 第 c 次使用需要 d + 26*(c-1)
; 步，只要所有位置的需求都不超过 k 即可。
;
; System V AMD64 ABI: rdi = s, rsi = t, edx = k

default rel

section .bss
convert_counts:
    resd 26

section .text
global canConvertString
canConvertString:
    mov     r9d, edx                ; 保存 k
    lea     r8, [rel convert_counts]
    xor     ecx, ecx
.zero:
    cmp     ecx, 26
    jge     .loop_init
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .zero

.loop_init:
    xor     ecx, ecx
.loop:
    mov     al, byte [rdi + rcx]
    mov     dl, byte [rsi + rcx]
    test    al, al
    jnz     .have_s
    test    dl, dl
    jz      .true
    jmp     .false
.have_s:
    test    dl, dl
    jz      .false
    movzx   eax, al
    movzx   edx, dl
    sub     edx, eax
    jns     .positive
    add     edx, 26
.positive:
    test    edx, edx
    jz      .next
    mov     eax, dword [r8 + rdx*4]
    inc     eax
    mov     dword [r8 + rdx*4], eax
    dec     eax
    imul    eax, eax, 26
    add     eax, edx
    cmp     eax, r9d
    jg      .false
.next:
    inc     ecx
    jmp     .loop

.true:
    mov     eax, 1
    ret
.false:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
