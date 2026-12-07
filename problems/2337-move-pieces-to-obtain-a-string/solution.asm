; LeetCode 2337. Move Pieces to Obtain a String
; bool canChange(char *start, char *target)
; 忽略空格后，两个字符串中的 L/R 序列必须完全一致。
; 对每一对匹配的字符：L 只能向左移动，所以 start 中的下标必须 >= target 中的下标；
; R 只能向右移动，所以 start 中的下标必须 <= target 中的下标。
;
; System V AMD64 ABI: rdi = start, rsi = target, 返回值 al

default rel

section .text
global canChange
canChange:
    xor     ecx, ecx                ; i, index in start
    xor     edx, edx                ; j, index in target
.next_piece:
    cmp     byte [rdi + rcx], 0
    je      .start_end
    cmp     byte [rdi + rcx], '_'
    jne     .skip_target
    inc     ecx
    jmp     .next_piece
.skip_target:
    cmp     byte [rsi + rdx], 0
    je      .fail                   ; target exhausted too early
    cmp     byte [rsi + rdx], '_'
    jne     .compare
    inc     edx
    jmp     .skip_target
.compare:
    mov     al, [rdi + rcx]
    cmp     al, [rsi + rdx]
    jne     .fail
    cmp     al, 'L'
    jne     .check_r
    cmp     ecx, edx
    jl      .fail                   ; L cannot move right
    jmp     .advance
.check_r:
    cmp     ecx, edx
    jg      .fail                   ; R cannot move left
.advance:
    inc     ecx
    inc     edx
    jmp     .next_piece
.start_end:
    ; start is exhausted; target must only have blanks left
    cmp     byte [rsi + rdx], 0
    je      .ok
    cmp     byte [rsi + rdx], '_'
    jne     .fail
    inc     edx
    jmp     .start_end
.ok:
    mov     eax, 1
    ret
.fail:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
