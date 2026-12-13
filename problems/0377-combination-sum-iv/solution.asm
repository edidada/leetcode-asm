; 377. Combination Sum IV -- 完全背包计数（顺序有关）
default rel
section .text
global combinationSum4
combinationSum4:
    lea     r8, [rel dp377]
    mov     ecx, esi                ; 清空 0..target
    mov     eax, edx
    xor     r9d, r9d
.z:
    cmp     r9d, eax
    jg      .zd
    mov     dword [r8 + r9*4], 0
    inc     r9d
    jmp     .z
.zd:
    mov     dword [r8], 1
    mov     r9d, 1
.outer:
    cmp     r9d, edx
    jg      .done
    xor     ecx, ecx
.inner:
    cmp     ecx, esi
    jge     .nexti
    movsxd  r10, ecx
    mov     r11d, [rdi + r10*4]
    cmp     r11d, r9d
    jg      .nextj
    mov     r10d, r9d
    sub     r10d, r11d
    movsxd  r10, r10d
    mov     eax, [r8 + r10*4]
    movsxd  r10, r9d
    add     [r8 + r10*4], eax
.nextj:
    inc     ecx
    jmp     .inner
.nexti:
    inc     r9d
    jmp     .outer
.done:
    movsxd  rdx, edx
    mov     eax, [r8 + rdx*4]
    ret

section .bss
align 4
dp377: resd 1001