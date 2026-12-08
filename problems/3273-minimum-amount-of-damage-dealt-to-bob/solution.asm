; LeetCode 3273. Minimum Amount of Damage Dealt to Bob
; long long minDamage(int power, int *damage, int damageSize,
;                     int *health, int healthSize)
; 每个敌人需要 ceil(health/power) 次攻击。按 t/d（攻击次数 / 每秒伤害）
; 升序击杀最优。用最大堆 heapsort 排序后模拟累计伤害。
;
; System V AMD64 ABI: edi = power, rsi = damage, edx = damageSize,
;                     rcx = health, r8d = healthSize, 返回值 rax

default rel

section .bss
align 16
pz_t: resd 100000
pz_d: resd 100000

section .text
global minDamage

; eax = 1 当且仅当 t[i]*d[j] > t[j]*d[i]（i 的比例更大）
greater:
    lea     r8, [rel pz_t]
    lea     r9, [rel pz_d]
    movsxd  r10, edi
    movsxd  r11, esi
    movsxd  rcx, dword [r8 + r10*4]
    movsxd  rdx, dword [r9 + r10*4]
    movsxd  rsi, dword [r8 + r11*4]
    movsxd  rdi, dword [r9 + r11*4]
    imul    rcx, rdi
    imul    rsi, rdx
    xor     eax, eax
    cmp     rcx, rsi
    setg    al
    ret

; 大顶堆下滤：edi = root, esi = end
sift_pz:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edi
    mov     r13d, esi
.loop:
    lea     ebx, [r12 + r12 + 1]
    cmp     ebx, r13d
    jg      .done
    lea     eax, [rbx + 1]
    cmp     eax, r13d
    jg      .have
    mov     edi, eax
    mov     esi, ebx
    call    greater
    test    eax, eax
    jz      .have
    inc     ebx
.have:
    mov     edi, ebx
    mov     esi, r12d
    call    greater
    test    eax, eax
    jz      .done
    lea     r8, [rel pz_t]
    lea     r9, [rel pz_d]
    movsxd  rdi, r12d
    movsxd  rsi, ebx
    mov     eax, dword [r8 + rdi*4]
    mov     ecx, dword [r8 + rsi*4]
    mov     dword [r8 + rdi*4], ecx
    mov     dword [r8 + rsi*4], eax
    mov     eax, dword [r9 + rdi*4]
    mov     ecx, dword [r9 + rsi*4]
    mov     dword [r9 + rdi*4], ecx
    mov     dword [r9 + rsi*4], eax
    mov     r12d, ebx
    jmp     .loop
.done:
    pop     r13
    pop     r12
    pop     rbx
    ret

minDamage:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12d, edx               ; n

    lea     r9, [rel pz_t]
    lea     r10, [rel pz_d]
    xor     r11d, r11d
.fill:
    cmp     r11d, r12d
    jge     .filled
    mov     eax, dword [rcx + r11*4]
    add     eax, edi
    dec     eax
    xor     edx, edx
    div     edi                     ; t = ceil(health / power)
    mov     dword [r9 + r11*4], eax
    mov     eax, dword [rsi + r11*4]
    mov     dword [r10 + r11*4], eax
    inc     r11d
    jmp     .fill
.filled:
    xor     r14, r14                ; 总伤害
    xor     ecx, ecx
.sumd:
    cmp     ecx, r12d
    jge     .sorted_sum
    movsxd  rax, dword [r10 + rcx*4]
    add     r14, rax
    inc     ecx
    jmp     .sumd
.sorted_sum:

    ; heapsort：按 t/d 升序
    mov     r13d, r12d
    sub     r13d, 2
    sar     r13d, 1
.build:
    test    r13d, r13d
    js      .bd
    mov     edi, r13d
    lea     esi, [r12 - 1]
    call    sift_pz
    dec     r13d
    jmp     .build
.bd:
    mov     r13d, r12d
    dec     r13d
.ext:
    test    r13d, r13d
    jle     .sorted
    lea     r8, [rel pz_t]
    lea     r9, [rel pz_d]
    movsxd  rax, r13d
    mov     ecx, dword [r8]
    mov     edx, dword [r8 + rax*4]
    mov     dword [r8], edx
    mov     dword [r8 + rax*4], ecx
    mov     ecx, dword [r9]
    mov     edx, dword [r9 + rax*4]
    mov     dword [r9], edx
    mov     dword [r9 + rax*4], ecx
    dec     r13d
    xor     edi, edi
    mov     esi, r13d
    call    sift_pz
    jmp     .ext
.sorted:
    xor     r15, r15                ; 答案
    xor     ecx, ecx
    lea     r8, [rel pz_t]
    lea     r9, [rel pz_d]
.sim:
    cmp     ecx, r12d
    jge     .sim_done
    movsxd  rax, dword [r8 + rcx*4]
    imul    rax, r14
    add     r15, rax
    movsxd  rdx, dword [r9 + rcx*4]
    sub     r14, rdx
    inc     ecx
    jmp     .sim
.sim_done:
    mov     rax, r15
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
