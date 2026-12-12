; LeetCode 2772. Apply Operations to Make All Array Elements Equal to Zero
; bool checkArray(int* nums, int numsSize, int k)
;
; 从左往右，用差分数组维护当前已被减掉的量；某位置剩余为正就必须从这里开一个长度为 k 的窗口。

section .bss
d2772: resd 100005

section .text
global checkArray
checkArray:
    push    rbx
    mov     rbx, rdi
    mov     r8d, esi                ; n
    mov     r9d, edx                ; k
    lea     rdi, [rel d2772]
    xor     ecx, ecx
.z:
    cmp     ecx, r8d
    jge     .zd
    mov     dword [rdi + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     ecx, ecx                ; i
    xor     r10d, r10d              ; sub
.l:
    cmp     ecx, r8d
    jge     .yes
    movsxd  rax, ecx
    add     r10d, [rdi + rax*4]     ; sub += d[i]
    mov     edx, [rbx + rax*4]
    sub     edx, r10d               ; 剩余
    js      .no
    test    edx, edx
    jz      .nx
    ; 需要开窗口
    mov     r11d, ecx
    add     r11d, r9d
    cmp     r11d, r8d
    jg      .no
    add     r10d, edx               ; sub += v
    movsxd  r11, r11d
    sub     [rdi + r11*4], edx      ; d[i+k] -= v
.nx:
    inc     ecx
    jmp     .l
.yes:
    mov     eax, 1
    pop     rbx
    ret
.no:
    xor     eax, eax
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
