; LeetCode 1196. How Many Apples Can You Put into the Basket
; int maxNumberOfApples(int *arr, int arrSize)
; 贪心：升序排序后从小到大装，直到总重超过 5000 为止。
;
; System V AMD64 ABI: rdi = arr, esi = arrSize

default rel

section .text
global maxNumberOfApples
maxNumberOfApples:
    ; 插入排序（数据量小）
    xor     ecx, ecx
.outer:
    inc     ecx
    cmp     ecx, esi
    jge     .greedy
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]      ; key
    mov     r8d, ecx
.shift:
    test    r8d, r8d
    jz      .place
    mov     eax, r8d
    dec     eax
    movsxd  r9, eax
    mov     r10d, [rdi + r9*4]
    cmp     r10d, edx
    jle     .place
    movsxd  r9, r8d
    mov     [rdi + r9*4], r10d
    dec     r8d
    jmp     .shift
.place:
    movsxd  r9, r8d
    mov     [rdi + r9*4], edx
    jmp     .outer

.greedy:
    xor     ecx, ecx                ; 下标
    xor     r8d, r8d                ; 累计重量
    xor     r9d, r9d                ; 个数
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    add     r8d, edx
    cmp     r8d, 5000
    jg      .done
    inc     r9d
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits