; LeetCode 1743. Restore the Array From Adjacent Pairs
; int *restoreArray(int **adjacentPairs, int adjacentPairsSize,
;                   int *adjacentPairsColSize, int *returnSize)
; 每个值最多有两个相邻值。用两个数组记录每个值的前两个邻居，
; 找到只出现一次的端点，然后沿着邻接关系走完整条路径。
; 值域为 [-100000, 100000]，统一加 100000 作为下标。
;
; System V AMD64 ABI:
;   rdi = adjacentPairs, esi = adjacentPairsSize,
;   rdx = adjacentPairsColSize, rcx = returnSize

default rel

section .bss
align 4
rs_n1:
    resd 200005
rs_n2:
    resd 200005
rs_deg:
    resd 200005
rs_result:
    resd 100005

section .text
global restoreArray
restoreArray:
    push    rbx
    push    r12
    push    r13

    mov     r12, rdi                ; adjacentPairs
    mov     rbx, rcx                ; returnSize
    lea     r8, [rel rs_n1]
    lea     r9, [rel rs_n2]
    lea     r10, [rel rs_deg]

    ; 清零度数数组
    mov     rdi, r10
    xor     eax, eax
    mov     ecx, 200005
    rep stosd

    xor     ecx, ecx
.build:
    cmp     ecx, esi
    jge     .find_start
    mov     r11, [r12 + rcx*8]
    movsxd  rax, dword [r11]        ; u
    movsxd  rdx, dword [r11 + 4]    ; v
    lea     rdi, [rax + 100000]     ; u 的下标
    lea     r11, [rdx + 100000]     ; v 的下标

    ; 把 v 加入 u 的邻接表
    mov     r13d, [r10 + rdi*4]
    test    r13d, r13d
    jnz     .u_second
    mov     [r8 + rdi*4], edx
    jmp     .u_inc
.u_second:
    mov     [r9 + rdi*4], edx
.u_inc:
    inc     dword [r10 + rdi*4]

    ; 把 u 加入 v 的邻接表
    mov     r13d, [r10 + r11*4]
    test    r13d, r13d
    jnz     .v_second
    mov     [r8 + r11*4], eax
    jmp     .v_inc
.v_second:
    mov     [r9 + r11*4], eax
.v_inc:
    inc     dword [r10 + r11*4]

    inc     ecx
    jmp     .build

.find_start:
    xor     eax, eax
.fs_loop:
    cmp     eax, 200001
    jge     .none
    cmp     dword [r10 + rax*4], 1
    je      .found
    inc     eax
    jmp     .fs_loop

.found:
    sub     eax, 100000             ; 还原成实际值
    movsxd  rax, eax
    lea     r10, [rel rs_result]
    mov     [r10], eax
    mov     ecx, 1
    mov     r11d, 0x80000000        ; prev（不可能出现的哨兵值）
    lea     edi, [rsi + 1]          ; n = pairs + 1
.trav:
    cmp     ecx, edi
    jge     .done
    lea     r13, [rax + 100000]
    mov     edx, [r8 + r13*4]
    cmp     edx, r11d
    jne     .have_next
    mov     edx, [r9 + r13*4]
.have_next:
    mov     [r10 + rcx*4], edx
    mov     r11d, eax
    movsxd  rax, edx
    inc     ecx
    jmp     .trav

.done:
    mov     [rbx], edi
    mov     rax, r10
    pop     r13
    pop     r12
    pop     rbx
    ret

.none:
    mov     dword [rbx], 0
    xor     eax, eax
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
