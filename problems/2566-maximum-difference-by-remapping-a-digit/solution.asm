; LeetCode 2566. Maximum Difference by Remapping a Digit
; int minMaxDifference(int num)
; 把 num 拆成十进制数字：
;   最大数：把从最高位开始第一个不是 9 的数字全部替换为 9；
;   最小数：把从最高位开始第一个不是 0 的数字全部替换为 0。
; 两者之差即为答案。
;
; System V AMD64 ABI: edi = num, 返回值 eax

default rel

section .text
global minMaxDifference
minMaxDifference:
    sub     rsp, 40                 ; 数字缓冲区
    mov     eax, edi
    lea     r8, [rsp]
    xor     ecx, ecx                ; 位数
    mov     r9d, 10
.conv:
    xor     edx, edx
    div     r9d
    add     dl, '0'
    mov     byte [r8 + rcx], dl     ; 低位在前
    inc     ecx
    test    eax, eax
    jnz     .conv

    ; 找最大数要替换的数字：从最高位扫描第一个 != '9'
    mov     r10d, -1
    mov     edx, ecx
    dec     edx
.fm:
    movzx   eax, byte [r8 + rdx]
    cmp     al, '9'
    jne     .fm_hit
    dec     edx
    jns     .fm
    jmp     .fm_done
.fm_hit:
    mov     r10d, eax
.fm_done:
    ; 找最小数要替换的数字：从最高位扫描第一个 != '0'
    mov     r11d, -1
    mov     edx, ecx
    dec     edx
.fn:
    movzx   eax, byte [r8 + rdx]
    cmp     al, '0'
    jne     .fn_hit
    dec     edx
    jns     .fn
    jmp     .fn_done
.fn_hit:
    mov     r11d, eax
.fn_done:
    ; 计算最大值
    xor     eax, eax
    mov     r9d, 1
    xor     edx, edx
.maxloop:
    cmp     edx, ecx
    jge     .maxdone
    movzx   esi, byte [r8 + rdx]
    cmp     esi, r10d
    jne     .mx_keep
    mov     esi, '9'
.mx_keep:
    sub     esi, '0'
    imul    esi, r9d
    add     eax, esi
    imul    r9d, r9d, 10
    inc     edx
    jmp     .maxloop
.maxdone:
    mov     r10d, eax               ; 最大值
    ; 计算最小值
    xor     eax, eax
    mov     r9d, 1
    xor     edx, edx
.minloop:
    cmp     edx, ecx
    jge     .mindone
    movzx   esi, byte [r8 + rdx]
    cmp     esi, r11d
    jne     .mn_keep
    mov     esi, '0'
.mn_keep:
    sub     esi, '0'
    imul    esi, r9d
    add     eax, esi
    imul    r9d, r9d, 10
    inc     edx
    jmp     .minloop
.mindone:
    sub     r10d, eax
    mov     eax, r10d
    add     rsp, 40
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
