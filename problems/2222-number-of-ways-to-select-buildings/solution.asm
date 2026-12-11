; LeetCode 2222. Number of Ways to Select Buildings
; long long numberOfWays(char* s)
;
; 枚举中间位置 i：010 型贡献「左侧 0 数 × 右侧 0 数」，101 型同理。

section .text
global numberOfWays
numberOfWays:
    push    rbx
    xor     r8d, r8d                 ; n
    xor     r9d, r9d                 ; 总 0
    xor     r10d, r10d               ; 总 1
.scan:
    movzx   eax, byte [rdi + r8]
    test    eax, eax
    jz      .scand
    cmp     eax, '0'
    jne     .one
    inc     r9d
    jmp     .nx
.one:
    inc     r10d
.nx:
    inc     r8d
    jmp     .scan
.scand:
    xor     rax, rax                 ; 答案
    xor     ecx, ecx                 ; 左侧 0
    xor     edx, edx                 ; 左侧 1
    xor     esi, esi                 ; i
.loop:
    cmp     esi, r8d
    jge     .done
    movsxd  rbx, esi
    movzx   ebx, byte [rdi + rbx]
    cmp     ebx, '0'
    jne     .is1
    ; 中间为 0 → 101
    mov     ebx, r10d
    sub     ebx, edx                 ; 右侧 1
    mov     ebx, ebx
    mov     r11d, edx
    imul    r11, rbx
    add     rax, r11
    inc     ecx
    jmp     .nx2
.is1:
    mov     ebx, r9d
    sub     ebx, ecx                 ; 右侧 0
    mov     ebx, ebx
    mov     r11d, ecx
    imul    r11, rbx
    add     rax, r11
    inc     edx
.nx2:
    inc     esi
    jmp     .loop
.done:
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
