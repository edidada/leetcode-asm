; LeetCode 3298. Count Substrings That Can Be Rearranged to Contain a String II
; long long validSubstringCount(char *word1, char *word2)
; 与 3297 完全相同的 O(n) 滑动窗口，适用于更长的字符串。
;
; System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 rax

default rel

section .text
global validSubstringCount
validSubstringCount:
    push    rbx
    mov     r8, rdi                 ; word1
    mov     r9, rsi                 ; word2
    sub     rsp, 224                ; req[26] @rsp, cnt[26] @rsp+104

    xor     eax, eax
    mov     ecx, 52
.z:
    mov     dword [rsp + rcx*4 - 4], eax
    dec     ecx
    jnz     .z

    xor     ecx, ecx
    xor     r10d, r10d
.fill2:
    movzx   eax, byte [r9 + rcx]
    test    al, al
    jz      .fill_done
    sub     eax, 97
    inc     dword [rsp + rax*4]
    inc     r10d
    inc     ecx
    jmp     .fill2
.fill_done:

    xor     esi, esi
.len1:
    cmp     byte [r8 + rsi], 0
    je      .len_done
    inc     esi
    jmp     .len1
.len_done:
    xor     ebx, ebx
    xor     r11d, r11d
    xor     edx, edx

.right:
    cmp     edx, esi
    jge     .done
    movzx   eax, byte [r8 + rdx]
    sub     eax, 97
    mov     ecx, dword [rsp + 104 + rax*4]
    inc     ecx
    mov     dword [rsp + 104 + rax*4], ecx
    cmp     ecx, dword [rsp + rax*4]
    jg      .no_dec
    dec     r10d
.no_dec:
    test    r10d, r10d
    jnz     .advance
.shift:
    mov     eax, esi
    sub     eax, edx
    movsxd  rax, eax
    add     rbx, rax
    movzx   eax, byte [r8 + r11]
    sub     eax, 97
    mov     ecx, dword [rsp + 104 + rax*4]
    dec     ecx
    mov     dword [rsp + 104 + rax*4], ecx
    cmp     ecx, dword [rsp + rax*4]
    jge     .no_inc
    inc     r10d
.no_inc:
    inc     r11d
    test    r10d, r10d
    jz      .shift
.advance:
    inc     edx
    jmp     .right
.done:
    mov     rax, rbx
    add     rsp, 224
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
