; LeetCode 2952. Minimum Number of Coins to be Added
; int minimumAddedCoins(int *coins, int coinsSize, int target)
; 排序后维护前缀可覆盖区间 [1, coverage]：
; 若下一枚硬币 <= coverage + 1 就扩展 coverage，否则必须补一枚 coverage + 1。
;
; System V AMD64 ABI: rdi = coins, esi = coinsSize, edx = target

default rel

section .text
global minimumAddedCoins
minimumAddedCoins:
    mov     r11d, edx               ; 保存 target
    sub     rsp, 8
    call    sort_i32
    add     rsp, 8

    xor     eax, eax                ; added = 0
    xor     ecx, ecx                ; coverage = 0
    xor     edx, edx                ; i = 0

.loop:
    cmp     ecx, r11d
    jge     .done
    cmp     edx, esi
    jge     .add_coin
    mov     r9d, dword [rdi + rdx*4]
    lea     r10d, [rcx + 1]
    cmp     r9d, r10d
    jg      .add_coin
    add     ecx, r9d
    inc     edx
    jmp     .loop

.add_coin:
    add     ecx, ecx
    inc     ecx                     ; coverage = coverage * 2 + 1
    inc     eax
    jmp     .loop

.done:
    ret

; 插入排序：rdi = 数组, esi = 长度，按升序原地排序
sort_i32:
    mov     ecx, 1
.outer:
    cmp     ecx, esi
    jge     .done
    mov     eax, dword [rdi + rcx*4]
    mov     edx, ecx
    dec     edx
.inner:
    cmp     edx, 0
    jl      .place
    mov     r8d, dword [rdi + rdx*4]
    cmp     r8d, eax
    jle     .place
    mov     dword [rdi + rdx*4 + 4], r8d
    dec     edx
    jmp     .inner
.place:
    lea     r9d, [rdx + 1]
    mov     dword [rdi + r9*4], eax
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
