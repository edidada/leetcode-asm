; LeetCode 2840. Check if Strings Can be Made Equal With Operations II
; bool checkStrings(char* s1, char* s2)
;
; 操作只交换同奇偶位置上的字符，所以两串在奇数位、偶数位上的字符多重集必须分别相同。

section .bss
cnt2840: resd 104

section .text
global checkStrings
checkStrings:
    push    rbx
    mov     rbx, rsi
    lea     r8, [rel cnt2840]
    xor     ecx, ecx
.z:
    cmp     ecx, 104
    jge     .zd
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     ecx, ecx
.s1:
    movzx   eax, byte [rdi + rcx]
    test    eax, eax
    jz      .s1d
    sub     eax, 97                 ; 0..25
    ; 偶数位 +0，奇数位 +26
    test    ecx, 1
    jz      .e1
    add     eax, 26
.e1:
    movsxd  rax, eax
    inc     dword [r8 + rax*4]
    inc     ecx
    jmp     .s1
.s1d:
    xor     ecx, ecx
.s2:
    movzx   eax, byte [rbx + rcx]
    test    eax, eax
    jz      .s2d
    sub     eax, 97
    test    ecx, 1
    jz      .e2
    add     eax, 26
.e2:
    movsxd  rax, eax
    dec     dword [r8 + rax*4]
    inc     ecx
    jmp     .s2
.s2d:
    xor     ecx, ecx
.chk:
    cmp     ecx, 104
    jge     .yes
    movsxd  rdx, ecx
    cmp     dword [r8 + rdx*4], 0
    jne     .no
    inc     ecx
    jmp     .chk
.yes:
    mov     eax, 1
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
