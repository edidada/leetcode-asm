; LeetCode 3547. Maximum Sum of Edge Values in a Graph
; long long maxScore(int n, int **edges, int edgesSize, int *edgesColSize)
; 图连通且每个点度数至多 2，所以整体是一条链或一个环。
; 最优填法把最大值放在度数高的位置：沿链/环按 “大、次大、大、次大” 的锯齿顺序填。
; 用双端窗口模拟该贪心：
;   a = b = n
;   for v = n-1 downto 1: score += a*v; a = b; b = v;
;   若是环，最后再加 a*b。
;
; System V AMD64 ABI:
;   rdi = n, rsi = edges, edx = edgesSize, ecx = edgesColSize

default rel

section .bss
align 4
me_deg:
    resd 50005

section .text
global maxScore
maxScore:
    lea     r8, [rel me_deg]
    mov     r9d, edi                ; n
    mov     r10d, edx               ; edgesSize

    ; 度数清零
    xor     ecx, ecx
.clr:
    cmp     ecx, r9d
    jge     .clr_done
    mov     dword [r8 + rcx*4], 0
    inc     ecx
    jmp     .clr
.clr_done:

    ; 统计度数
    xor     ecx, ecx
.deg:
    cmp     ecx, r10d
    jge     .deg_done
    movsxd  rax, ecx
    mov     r11, [rsi + rax*8]
    mov     edx, [r11]
    movsxd  rdx, edx
    inc     dword [r8 + rdx*4]
    mov     edi, [r11 + 4]
    movsxd  rdi, edi
    inc     dword [r8 + rdi*4]
    inc     ecx
    jmp     .deg
.deg_done:

    ; 判断是否所有点度数都是 2（环）
    xor     ecx, ecx
.cyc:
    cmp     ecx, r9d
    jge     .is_cycle
    cmp     dword [r8 + rcx*4], 2
    jne     .is_path
    inc     ecx
    jmp     .cyc
.is_cycle:
    mov     r11d, 1
    jmp     .score
.is_path:
    xor     r11d, r11d

.score:
    movsxd  rax, r9d                ; right = n
    mov     r10, rax                ; a
    mov     rsi, rax                ; b
    xor     edi, edi                ; score
    mov     rdx, rax
    dec     rdx                     ; v = n-1
.loop:
    cmp     rdx, 1
    jl      .loop_done
    mov     rax, r10
    imul    rax, rdx
    add     rdi, rax
    mov     r10, rsi
    mov     rsi, rdx
    dec     rdx
    jmp     .loop
.loop_done:
    test    r11d, r11d
    jz      .ret
    mov     rax, r10
    imul    rax, rsi
    add     rdi, rax
.ret:
    mov     rax, rdi
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
