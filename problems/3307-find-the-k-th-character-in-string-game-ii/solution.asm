; LeetCode 3307. Find the K-th Character in String Game II
; char kthCharacter(long long k, int *operations, int operationsSize)
; 从最后一次操作倒推：第 i 次操作把长度翻倍，后半段由该操作生成。
; 若 k 落在后半段则减去一半，并在 operations[i] == 1 时累加字符偏移。
;
; System V AMD64 ABI: rdi = k, rsi = operations, edx = operationsSize

default rel

section .text
global kthCharacter
kthCharacter:
    xor     eax, eax                ; 字符偏移
    mov     ecx, edx
    dec     ecx                     ; i = operationsSize - 1
.loop:
    test    ecx, ecx
    js      .done
    cmp     ecx, 62
    ja      .next                   ; 2^i 已超过 k 的上界，必然落在前半段
    mov     r8, 1
    shl     r8, cl                  ; half = 1 << i
    cmp     rdi, r8
    jle     .next
    sub     rdi, r8                 ; 进入后半段
    cmp     dword [rsi + rcx*4], 0
    je      .next
    inc     eax
    cmp     rdi, 1
    je      .done
.next:
    dec     ecx
    jmp     .loop
.done:
    mov     ecx, 26
    xor     edx, edx
    div     ecx
    lea     eax, [rdx + 'a']
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
