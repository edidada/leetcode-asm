; LeetCode 2839. Check if Strings Can be Made Equal With Operations I
; bool canBeEqualStrings(char *s1, char *s2)
; 操作只能交换下标 i 与 i+2，因此偶数位之间、奇数位之间可以任意重排。
; 只要 s1 与 s2 的偶数位字符集合相同、奇数位字符集合也相同即可。
; 字符串长度固定为 4，直接排序比较两组字符。
;
; System V AMD64 ABI: rdi = s1, rsi = s2, 返回值 eax = 0/1

default rel

section .text
global canBeEqualStrings
canBeEqualStrings:
    ; 偶数位 s1[0], s1[2]
    movzx   eax, byte [rdi]
    movzx   ecx, byte [rdi + 2]
    cmp     eax, ecx
    jle     .e1_ok
    xchg    eax, ecx
.e1_ok:
    ; 偶数位 s2[0], s2[2]
    movzx   edx, byte [rsi]
    movzx   r8d, byte [rsi + 2]
    cmp     edx, r8d
    jle     .e2_ok
    xchg    edx, r8d
.e2_ok:
    cmp     eax, edx
    jne     .no
    cmp     ecx, r8d
    jne     .no

    ; 奇数位 s1[1], s1[3]
    movzx   eax, byte [rdi + 1]
    movzx   ecx, byte [rdi + 3]
    cmp     eax, ecx
    jle     .o1_ok
    xchg    eax, ecx
.o1_ok:
    ; 奇数位 s2[1], s2[3]
    movzx   edx, byte [rsi + 1]
    movzx   r8d, byte [rsi + 3]
    cmp     edx, r8d
    jle     .o2_ok
    xchg    edx, r8d
.o2_ok:
    cmp     eax, edx
    jne     .no
    cmp     ecx, r8d
    jne     .no

    mov     eax, 1
    ret

.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
