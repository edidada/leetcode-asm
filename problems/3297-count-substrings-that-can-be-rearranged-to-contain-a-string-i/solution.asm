; LeetCode 3297. Count Substrings That Can Be Rearranged to Contain a String I
; long long validSubstringCount(char *word1, char *word2)
; 滑动窗口：窗口内的字母计数能覆盖 word2 的计数时，所有以当前 left 开头、
; 右端点 >= right 的子串都合法，累加 n - right 后收缩左端。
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

    ; 统计 word2 需求
    xor     ecx, ecx
    xor     r10d, r10d              ; 还缺的字母总数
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
    xor     ebx, ebx                ; 答案
    xor     r11d, r11d              ; left
    xor     edx, edx                ; right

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
