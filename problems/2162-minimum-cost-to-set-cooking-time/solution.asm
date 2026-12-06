; LeetCode 2162. Minimum Cost to Set Cooking Time
; int minCostSetTime(int startAt, int moveCost, int pushCost, int targetSeconds)
; 目标时间只有两种合法表示：m = t / 60, s = t % 60，
; 以及 m - 1, s + 60（当分钟数大于 0 时）。分别模拟按键代价取较小值。
;
; 数字表示：分钟部分不带前导 0；秒数固定两位；整体再去除前导 0。

default rel

section .text

; 内部函数：计算某个 mm:ss 表示的按键代价
; 输入 eax = 分钟, ecx = 秒, r8d = startAt, r9d = moveCost, r10d = pushCost
; 输出 eax = cost
cost_time:
    sub     rsp, 16

    ; 拆出 4 个数字：mt, mo, st, so
    xor     edx, edx
    mov     edi, 10
    div     edi                     ; eax = mt, edx = mo
    mov     byte [rsp], al
    mov     byte [rsp + 1], dl

    mov     eax, ecx
    xor     edx, edx
    div     edi                     ; eax = st, edx = so
    mov     byte [rsp + 2], al
    mov     byte [rsp + 3], dl

    ; 根据前导 0 选择起始数字下标
    cmp     byte [rsp], 0
    jne     .idx0
    cmp     byte [rsp + 1], 0
    jne     .idx1
    cmp     byte [rsp + 2], 0
    jne     .idx2
    mov     esi, 3
    jmp     .scan_init
.idx0:
    xor     esi, esi
    jmp     .scan_init
.idx1:
    mov     esi, 1
    jmp     .scan_init
.idx2:
    mov     esi, 2

.scan_init:
    xor     eax, eax                ; cost
    mov     edx, r8d                ; 上一个按下的数字
.loop:
    cmp     esi, 4
    jge     .done
    movzx   ecx, byte [rsp + rsi]
    cmp     ecx, edx
    je      .same
    add     eax, r9d
.same:
    add     eax, r10d
    mov     edx, ecx
    inc     esi
    jmp     .loop
.done:
    add     rsp, 16
    ret

global minCostSetTime
minCostSetTime:
    push    rbx
    push    r12
    sub     rsp, 8

    mov     r8d, edi                ; startAt
    mov     r9d, esi                ; moveCost
    mov     r10d, edx               ; pushCost
    mov     r11d, ecx               ; targetSeconds
    mov     ebx, 0x7fffffff         ; best

    ; 表示一：m = t / 60, s = t % 60
    mov     eax, r11d
    xor     edx, edx
    mov     ecx, 60
    div     ecx
    cmp     eax, 99
    ja      .cand2
    mov     ecx, edx
    call    cost_time
    mov     ebx, eax

.cand2:
    ; 表示二：m = t / 60 - 1, s = t % 60 + 60
    cmp     r11d, 60
    jl      .done
    mov     eax, r11d
    xor     edx, edx
    mov     ecx, 60
    div     ecx
    dec     eax
    cmp     eax, 99
    ja      .done
    mov     ecx, edx
    add     ecx, 60
    cmp     ecx, 99
    ja      .done
    call    cost_time
    cmp     eax, ebx
    jae     .done
    mov     ebx, eax

.done:
    mov     eax, ebx
    add     rsp, 8
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
