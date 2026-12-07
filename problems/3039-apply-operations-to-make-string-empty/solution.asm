; LeetCode 3039. Apply Operations to Make String Empty
; char *lastNonEmptyString(char *s)
; 每轮删除每种字符当前最靠前的出现位置。最后一轮之前保留下来的，
; 正是出现次数等于最大频次的字符，且每个字符只剩最后一次出现。
;
; System V AMD64 ABI: rdi = s, 返回值 rax

default rel

section .bss
align 4
lne_cnt:
    resd    26
lne_last:
    resd    26
lne_out:
    resb    100005

section .text
global lastNonEmptyString
lastNonEmptyString:
    mov     r8, rdi                 ; s
    lea     rdi, [rel lne_cnt]
    xor     eax, eax
    mov     ecx, 26
    rep     stosd                   ; 清零频次
    lea     rdi, [rel lne_last]
    mov     ecx, 26
    rep     stosd                   ; 清零最后出现位置

    xor     ecx, ecx
    xor     r9d, r9d                ; 最大频次
.count:
    movzx   eax, byte [r8 + rcx]
    test    eax, eax
    jz      .build
    sub     eax, 'a'
    lea     rdi, [rel lne_cnt]
    inc     dword [rdi + rax*4]
    mov     edx, dword [rdi + rax*4]
    cmp     edx, r9d
    jle     .no_update
    mov     r9d, edx
.no_update:
    lea     rdi, [rel lne_last]
    mov     dword [rdi + rax*4], ecx ; 记录该字符最后出现的位置
    inc     ecx
    jmp     .count

.build:
    lea     rdi, [rel lne_out]
    xor     ecx, ecx                ; 输入下标
    xor     edx, edx                ; 输出长度
.build_loop:
    movzx   eax, byte [r8 + rcx]
    test    eax, eax
    jz      .done
    sub     eax, 'a'
    lea     rsi, [rel lne_cnt]
    cmp     dword [rsi + rax*4], r9d
    jne     .build_next
    lea     rsi, [rel lne_last]
    cmp     dword [rsi + rax*4], ecx
    jne     .build_next
    mov     al, byte [r8 + rcx]
    mov     byte [rdi + rdx], al
    inc     edx
.build_next:
    inc     ecx
    jmp     .build_loop

.done:
    mov     byte [rdi + rdx], 0
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
