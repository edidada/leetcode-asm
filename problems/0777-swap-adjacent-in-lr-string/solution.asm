; LeetCode 777. Swap Adjacent in LR String
; bool canTransform(char *start, char *result)
;
; XL->LX 让 L 只能左移；RX->XR 让 R 只能右移。
; 因此去掉 X 后两串必须完全相同，且对应位置上 L 的起点下标 ≥ 终点下标、R 的起点 ≤ 终点。

default rel
section .text
global canTransform
canTransform:
    xor     eax, eax                ; i
    xor     ecx, ecx                ; j
.loop:
    ; 跳过 X
.skp:
    cmp     byte [rdi + rax], 0
    je      .skp_done
    cmp     byte [rdi + rax], 'X'
    jne     .skp_done
    inc     eax
    jmp     .skp
.skp_done:
.skq:
    cmp     byte [rsi + rcx], 0
    je      .skq_done
    cmp     byte [rsi + rcx], 'X'
    jne     .skq_done
    inc     ecx
    jmp     .skq
.skq_done:
    movzx   edx, byte [rdi + rax]
    movzx   r8d, byte [rsi + rcx]
    cmp     dl, r8b
    jne     .no
    test    dl, dl
    jz      .yes
    cmp     dl, 'L'
    jne     .isr
    cmp     ecx, eax
    ja      .no                     ; L 不能右移
    jmp     .adv
.isr:
    cmp     ecx, eax
    jb      .no                     ; R 不能左移
.adv:
    inc     eax
    inc     ecx
    jmp     .loop
.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits