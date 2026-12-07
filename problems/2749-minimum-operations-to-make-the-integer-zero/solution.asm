; LeetCode 2749. Minimum Operations to Make the Integer Zero
; int makeTheIntegerZero(int num1, int num2)
; 枚举操作次数 k，令 v = num1 - k * num2。
; v 能表示成恰好 k 个 2 的幂之和，当且仅当 popcount(v) <= k <= v。
;
; System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

default rel

section .text
global makeTheIntegerZero
makeTheIntegerZero:
    movsxd  r8, edi                 ; num1
    movsxd  r9, esi                 ; num2
    mov     ecx, 1                  ; k

.loop:
    cmp     ecx, 64
    jg      .fail
    movsxd  rax, ecx
    imul    rax, r9
    mov     r10, r8
    sub     r10, rax                ; v = num1 - k * num2
    js      .next                   ; v < 0
    movsxd  rax, ecx
    cmp     r10, rax
    jl      .next                   ; k > v

    ; 计算 v 的 popcount
    mov     r11, r10
    xor     edx, edx
.popcount:
    test    r11, r11
    jz      .pc_done
    mov     rax, r11
    and     eax, 1
    add     edx, eax
    shr     r11, 1
    jmp     .popcount
.pc_done:
    cmp     edx, ecx
    jle     .found

.next:
    inc     ecx
    jmp     .loop

.found:
    mov     eax, ecx
    ret
.fail:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
