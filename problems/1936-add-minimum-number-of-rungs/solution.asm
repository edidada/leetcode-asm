; LeetCode 1936. Add Minimum Number of Rungs
; int addRungs(int *rungs, int rungsSize, int dist)
; 从 0 出发依次经过每个横档，相邻两档间距为 gap。若 gap > dist，
; 需要额外添加 ceil(gap / dist) - 1 = (gap - 1) / dist 个横档。
;
; System V AMD64 ABI: rdi = rungs, esi = rungsSize, edx = dist, 返回值 eax

default rel

section .text
global addRungs
addRungs:
    movsxd  r10, edx                ; dist
    xor     r8, r8                  ; 上一个横档位置
    xor     r9, r9                  ; 需要添加的横档数
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  rax, dword [rdi + rcx*4]
    sub     rax, r8                 ; gap
    cmp     rax, r10
    jle     .next
    dec     rax
    xor     edx, edx
    div     r10
    add     r9, rax
.next:
    movsxd  r8, dword [rdi + rcx*4]
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
