; LeetCode 1657. Determine if Two Strings Are Close
; bool closeStrings(char *word1, char *word2)
; 两个字符串 "close" 当且仅当：
;   1. 长度相同；
;   2. 出现的字符集合相同；
;   3. 字符频次的多重集合相同。
; 统计 26 个字母的频次，排序后比较即可。
;
; System V AMD64 ABI: rdi = word1, rsi = word2, 返回值 al

default rel

section .text
global closeStrings
closeStrings:
    mov     r10, rdi                ; word1
    mov     r11, rsi                ; word2
    sub     rsp, 224                ; 两个 26 项的计数数组

    mov     rdi, rsp
    xor     eax, eax
    mov     ecx, 52
    rep stosd

    ; 统计 word1
    xor     r8d, r8d
.c1:
    movzx   eax, byte [r10 + r8]
    test    eax, eax
    je      .c1_done
    sub     eax, 'a'
    inc     dword [rsp + rax*4]
    inc     r8d
    jmp     .c1
.c1_done:
    ; 统计 word2
    xor     r9d, r9d
.c2:
    movzx   eax, byte [r11 + r9]
    test    eax, eax
    je      .c2_done
    sub     eax, 'a'
    inc     dword [rsp + 104 + rax*4]
    inc     r9d
    jmp     .c2
.c2_done:
    cmp     r8d, r9d
    jne     .false

    ; 字符集合必须相同
    xor     ecx, ecx
.presence:
    cmp     ecx, 26
    jge     .sort1_start
    mov     eax, dword [rsp + rcx*4]
    mov     edx, dword [rsp + 104 + rcx*4]
    test    eax, eax
    je      .a_zero
    test    edx, edx
    je      .false
    jmp     .presence_next
.a_zero:
    test    edx, edx
    jne     .false
.presence_next:
    inc     ecx
    jmp     .presence

    ; 对 word1 的频次数组插入排序
.sort1_start:
    mov     ecx, 1
.sort1:
    cmp     ecx, 26
    jge     .sort2_start
    mov     eax, dword [rsp + rcx*4]
    mov     rsi, rcx
    dec     rsi
.s1_inner:
    cmp     rsi, 0
    jl      .s1_place
    mov     edx, dword [rsp + rsi*4]
    cmp     edx, eax
    jle     .s1_place
    mov     dword [rsp + rsi*4 + 4], edx
    dec     rsi
    jmp     .s1_inner
.s1_place:
    mov     dword [rsp + rsi*4 + 4], eax
    inc     ecx
    jmp     .sort1

    ; 对 word2 的频次数组插入排序
.sort2_start:
    mov     ecx, 1
.sort2:
    cmp     ecx, 26
    jge     .compare_arrays
    mov     eax, dword [rsp + 104 + rcx*4]
    mov     rsi, rcx
    dec     rsi
.s2_inner:
    cmp     rsi, 0
    jl      .s2_place
    mov     edx, dword [rsp + 104 + rsi*4]
    cmp     edx, eax
    jle     .s2_place
    mov     dword [rsp + 104 + rsi*4 + 4], edx
    dec     rsi
    jmp     .s2_inner
.s2_place:
    mov     dword [rsp + 104 + rsi*4 + 4], eax
    inc     ecx
    jmp     .sort2

.compare_arrays:
    xor     ecx, ecx
.compare_loop:
    cmp     ecx, 26
    jge     .true
    mov     eax, dword [rsp + rcx*4]
    cmp     eax, dword [rsp + 104 + rcx*4]
    jne     .false
    inc     ecx
    jmp     .compare_loop

.true:
    mov     eax, 1
    jmp     .epilogue
.false:
    xor     eax, eax
.epilogue:
    add     rsp, 224
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
