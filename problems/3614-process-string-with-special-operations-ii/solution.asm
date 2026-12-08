; LeetCode 3614. Process String with Special Operations II
; char processStr(char *s, long long k)
; 操作规则：
;   小写字母：追加到结果末尾
;   '#'：把当前结果复制一份接到末尾（长度翻倍）
;   '*'：删除末尾字符
;   '%'：反转当前结果
;
; 先正序只维护结果长度（长度不超过 1e15，用 64 位），
; 再从后往前逆向定位第 k 个字符来自哪里。
;
; System V AMD64 ABI: rdi = s, rsi = k，返回值 al

default rel

section .text
global processStr
processStr:
    ; 求字符串长度
    xor     ecx, ecx
.len_loop:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len_loop
.len_done:
    mov     r9d, ecx                ; n
    xor     r8, r8                  ; 结果长度
    xor     ecx, ecx

.forward:
    cmp     ecx, r9d
    jge     .forward_done
    mov     al, [rdi + rcx]
    cmp     al, 35                  ; '#'
    je      .f_dup
    cmp     al, 42                  ; '*'
    je      .f_del
    cmp     al, 37                  ; '%'
    je      .f_next
    inc     r8
    jmp     .f_next
.f_dup:
    add     r8, r8
    jmp     .f_next
.f_del:
    test    r8, r8
    jz      .f_next
    dec     r8
.f_next:
    inc     ecx
    jmp     .forward
.forward_done:
    cmp     rsi, r8
    jl      .reverse
    mov     al, '.'
    ret

.reverse:
    mov     ecx, r9d
    dec     ecx
.rev_loop:
    test    ecx, ecx
    js      .out
    mov     al, [rdi + rcx]
    cmp     al, 35
    je      .r_dup
    cmp     al, 42
    je      .r_del
    cmp     al, 37
    je      .r_rev

    ; 普通字母：删除末尾一个字符后判断 k 是否就是它
    dec     r8
    cmp     rsi, r8
    jne     .r_next
    ret

.r_dup:
    ; 长度减半；若 k 落在后半段则映射到前半段
    mov     rax, r8
    shr     rax, 1
    cmp     rsi, rax
    jl      .r_dup_set
    sub     rsi, rax
.r_dup_set:
    mov     r8, rax
    jmp     .r_next

.r_del:
    ; 逆操作：长度加一
    inc     r8
    jmp     .r_next

.r_rev:
    ; 反转：k -> len - 1 - k
    mov     rax, r8
    dec     rax
    sub     rax, rsi
    mov     rsi, rax

.r_next:
    dec     ecx
    jmp     .rev_loop

.out:
    mov     al, '.'
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
