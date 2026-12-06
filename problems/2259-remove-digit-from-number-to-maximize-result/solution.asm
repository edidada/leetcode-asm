; LeetCode 2259. Remove Digit From Number to Maximize Result
; char *removeDigit(char *number, char digit)
; 需要在所有出现的 digit 中选一个删除，使剩下的数最大。
; 从左到右找到第一个满足 number[i+1] > digit 的位置立即删除；
; 若不存在这样的位置，则删除最后一个出现的 digit。删除后原地左移。
;
; System V AMD64 ABI: rdi = number, sil = digit, 返回值 rax = number

default rel

section .text
global removeDigit
removeDigit:
    xor     ecx, ecx                ; 扫描下标
    mov     r8d, -1                 ; 最后一个出现的下标
.scan:
    mov     al, byte [rdi + rcx]
    test    al, al
    jz      .choose
    cmp     al, sil
    jne     .next
    mov     r8d, ecx                ; 记录当前出现位置
    mov     al, byte [rdi + rcx + 1]
    cmp     al, sil
    ja      .choose_this            ; 下一位更大，删这一位最优
.next:
    inc     ecx
    jmp     .scan

.choose_this:
    mov     r8d, ecx

.choose:
    lea     ecx, [r8 + 1]           ; 源下标
    mov     edx, r8d                ; 目标下标
.shift:
    mov     al, byte [rdi + rcx]
    mov     byte [rdi + rdx], al
    test    al, al
    jz      .done
    inc     ecx
    inc     edx
    jmp     .shift
.done:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
