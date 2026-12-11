; LeetCode 2369. Check if There is a Valid Partition For The Array
; bool validPartition(int* nums, int numsSize)

section .bss
dp2369: resd 100005

section .text
global validPartition
validPartition:
    push    rbx
    mov     rbx, rdi
    mov     r8d, esi                 ; n
    lea     rdi, [rel dp2369]
    xor     ecx, ecx
.z:
    cmp     ecx, r8d
    jg      .zd
    movsxd  rax, ecx
    mov     dword [rdi + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    mov     dword [rdi], 1           ; dp[0] = 1
    mov     ecx, 1                   ; i
.i:
    cmp     ecx, r8d
    jge     .id
    movsxd  rax, ecx
    mov     r9d, [rbx + rax*4]       ; nums[i]
    mov     r10d, [rbx + rax*4 - 4]  ; nums[i-1]
    ; 两块相同
    cmp     r9d, r10d
    jne     .t3
    movsxd  rax, ecx
    dec     rax                      ; i-1
    cmp     dword [rdi + rax*4], 0   ; dp[i-1]
    je      .t3
    movsxd  rax, ecx
    inc     rax
    mov     dword [rdi + rax*4], 1
    jmp     .nxt
.t3:
    cmp     ecx, 2
    jl      .nxt
    movsxd  rax, ecx
    mov     r11d, [rbx + rax*4 - 8]  ; nums[i-2]
    movsxd  rax, ecx
    sub     rax, 2                   ; i-2
    cmp     dword [rdi + rax*4], 0   ; dp[i-2]
    je      .nxt
    ; 三块相同
    cmp     r9d, r10d
    jne     .cons
    cmp     r10d, r11d
    jne     .cons
    movsxd  rax, ecx
    inc     rax
    mov     dword [rdi + rax*4], 1
    jmp     .nxt
.cons:
    ; 连续递增三块
    mov     eax, r11d
    inc     eax
    cmp     r10d, eax
    jne     .nxt
    inc     eax
    cmp     r9d, eax
    jne     .nxt
    movsxd  rax, ecx
    inc     rax
    mov     dword [rdi + rax*4], 1
.nxt:
    inc     ecx
    jmp     .i
.id:
    movsxd  rax, r8d
    mov     eax, [rdi + rax*4]
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
