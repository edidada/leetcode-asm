; LeetCode 2350. Shortest Impossible Sequence of Rolls
; int shortestSequence(int *rolls, int rollsSize, int k)
; 长度 L 的所有序列都能作为子序列出现，当且仅当能依次找到 L 组
; 完整的 1..k。扫描 rolls，收集当前组中未出现过的点数；收齐 k 个
; 就算完成一组，组数加一。最终答案为组数 + 1。
;
; System V AMD64 ABI: rdi = rolls, esi = rollsSize, edx = k, 返回值 eax

default rel

section .bss
ss_seen:
    resb 100001                     ; 每个点数是否已在当前组出现

section .text
global shortestSequence
shortestSequence:
    lea     r8, [rel ss_seen]
    xor     ecx, ecx
.clear_start:
    cmp     ecx, edx
    jg      .cleared_start
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .clear_start
.cleared_start:
    xor     r9d, r9d                ; distinct count in current group
    mov     r10d, 1                 ; answer = completed groups + 1
    xor     ecx, ecx                ; index
.loop:
    cmp     ecx, esi
    jge     .done
    mov     eax, [rdi + rcx*4]      ; roll value
    cmp     byte [r8 + rax], 0
    jne     .next
    mov     byte [r8 + rax], 1
    inc     r9d
    cmp     r9d, edx
    jl      .next
    inc     r10d                    ; one complete set finished
    xor     r9d, r9d
    mov     r11d, 1
.clear:
    cmp     r11d, edx
    jg      .cleared
    mov     byte [r8 + r11], 0
    inc     r11d
    jmp     .clear
.cleared:
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
