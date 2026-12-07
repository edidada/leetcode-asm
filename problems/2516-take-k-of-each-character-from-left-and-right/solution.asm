; LeetCode 2516. Take K of Each Character From Left and Right
; int takeCharacters(char *s, int k)
; 反向思考：要取走至少 k 个 'a'、'b'、'c'，等价于在字符串中间保留
; 一段尽可能长的子串，使得每种字符在子串中的出现次数不超过
; 总数 - k。用滑动窗口求这段最长保留区间，答案为 n - 最长长度。
;
; System V AMD64 ABI: rdi = s, esi = k, 返回值 eax

default rel

section .bss
align 4
tk_total:
    resd 3
tk_win:
    resd 3

section .text
global takeCharacters
takeCharacters:
    lea     r8, [rel tk_total]
    mov     dword [r8], 0
    mov     dword [r8 + 4], 0
    mov     dword [r8 + 8], 0

    xor     r9d, r9d                ; n
.len:
    movzx   eax, byte [rdi + r9]
    test    al, al
    jz      .len_done
    sub     eax, 'a'
    inc     dword [r8 + rax*4]
    inc     r9d
    jmp     .len
.len_done:
    cmp     dword [r8], esi
    jl      .fail
    cmp     dword [r8 + 4], esi
    jl      .fail
    cmp     dword [r8 + 8], esi
    jl      .fail

    lea     r10, [rel tk_win]
    mov     dword [r10], 0
    mov     dword [r10 + 4], 0
    mov     dword [r10 + 8], 0
    xor     ecx, ecx                ; left
    xor     edx, edx                ; right
    xor     r11d, r11d              ; best kept length

.window:
    cmp     edx, r9d
    jge     .done
    movzx   eax, byte [rdi + rdx]
    sub     eax, 'a'
    inc     dword [r10 + rax*4]

.shrink:
    mov     eax, dword [r8]
    sub     eax, dword [r10]
    cmp     eax, esi
    jl      .do_shrink
    mov     eax, dword [r8 + 4]
    sub     eax, dword [r10 + 4]
    cmp     eax, esi
    jl      .do_shrink
    mov     eax, dword [r8 + 8]
    sub     eax, dword [r10 + 8]
    cmp     eax, esi
    jl      .do_shrink
    jmp     .shrink_done

.do_shrink:
    movzx   eax, byte [rdi + rcx]
    sub     eax, 'a'
    dec     dword [r10 + rax*4]
    inc     ecx
    jmp     .shrink

.shrink_done:
    mov     eax, edx
    sub     eax, ecx
    inc     eax
    cmp     eax, r11d
    jle     .no_better
    mov     r11d, eax
.no_better:
    inc     edx
    jmp     .window

.done:
    mov     eax, r9d
    sub     eax, r11d
    ret
.fail:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
