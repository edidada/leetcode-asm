; LeetCode 2231. Largest Number After Digit Swaps by Parity
; int largestInteger(int num)
; 同奇偶性的数字可以互换位置。把所有数字按低位到高位存到栈上，
; 然后对每种奇偶性做选择排序（低位在前时升序，等价于高位在前时降序），
; 最后重新组合成整数。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global largestInteger
largestInteger:
    sub     rsp, 48
    mov     eax, edi
    xor     ecx, ecx                ; 位数
    mov     r8d, 10
.extract:
    xor     edx, edx
    div     r8d
    mov     dword [rsp + rcx*4], edx
    inc     ecx
    test    eax, eax
    jnz     .extract

    xor     r9d, r9d                ; i
.outer:
    cmp     r9d, ecx
    jge     .build
    lea     r10d, [r9 + 1]          ; j
    mov     r11d, r9d               ; 同奇偶性中的最小值下标
.inner:
    cmp     r10d, ecx
    jge     .swap
    mov     eax, dword [rsp + r10*4]
    mov     edx, dword [rsp + r9*4]
    xor     eax, edx
    test    eax, 1                  ; 奇偶性不同则跳过
    jnz     .skip
    mov     eax, dword [rsp + r10*4]
    cmp     eax, dword [rsp + r11*4]
    jge     .skip
    mov     r11d, r10d
.skip:
    inc     r10d
    jmp     .inner

.swap:
    cmp     r11d, r9d
    je      .next_i
    mov     eax, dword [rsp + r11*4]
    mov     edx, dword [rsp + r9*4]
    mov     dword [rsp + r11*4], edx
    mov     dword [rsp + r9*4], eax
.next_i:
    inc     r9d
    jmp     .outer

.build:
    xor     eax, eax
    lea     r9d, [rcx - 1]
.build_loop:
    test    r9d, r9d
    js      .done
    imul    eax, eax, 10
    add     eax, dword [rsp + r9*4]
    dec     r9d
    jmp     .build_loop

.done:
    add     rsp, 48
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
