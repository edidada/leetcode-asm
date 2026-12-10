; LeetCode 1250. Check If It Is a Good Array
; bool isGoodArray(int* nums, int numsSize)
;
; 裴蜀定理：存在整数系数 x_i 使 sum(a_i * x_i) = 1，当且仅当所有数的 gcd 为 1。

section .text
global isGoodArray
isGoodArray:
    movsxd  rax, dword [rdi]          ; 当前 gcd
    mov     r11d, esi
    dec     r11d                      ; 剩余元素个数
    mov     r8, rdi
.l:
    test    r11d, r11d
    jz      .done
    add     r8, 4
    movsxd  rsi, dword [r8]           ; 下一个数
.g:
    test    rsi, rsi
    jz      .g2
    xor     edx, edx
    div     rsi                       ; rdx = rax % rsi
    mov     rax, rsi
    mov     rsi, rdx
    jmp     .g
.g2:
    dec     r11d
    jmp     .l
.done:
    cmp     rax, 1
    sete    al
    movzx   eax, al
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
