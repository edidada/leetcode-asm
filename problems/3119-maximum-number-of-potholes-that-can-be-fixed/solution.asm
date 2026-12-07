; LeetCode 3119. Maximum Number of Potholes That Can Be Fixed
; int maxPotholes(char *road, int k)
; 统计每个长度的连续坑洞段数量，从最长的段开始贪心修复：
; 一次修复 t 个连续坑洞花费 t+1。预算不足整段时，把剩余的段
; 降级为长度 len-1 的段继续处理。
;
; System V AMD64 ABI: rdi = road, esi = k, 返回值 eax

default rel

section .bss
align 4
pothole_cnt:
    resd 100002

section .text
global maxPotholes
maxPotholes:
    lea     r8, [rel pothole_cnt]
    xor     eax, eax
.clear:
    cmp     eax, 100002
    jge     .clear_done
    mov     dword [r8 + rax*4], 0
    inc     eax
    jmp     .clear
.clear_done:
    xor     ecx, ecx                ; 当前连续 'x' 的长度
    xor     edx, edx                ; 下标
    xor     r10d, r10d              ; 最大段长
.scan:
    movzx   eax, byte [rdi + rdx]
    test    eax, eax
    je      .end_scan
    cmp     eax, 'x'
    jne     .dot
    inc     ecx
    cmp     ecx, r10d
    jle     .scan_next
    mov     r10d, ecx
.scan_next:
    inc     edx
    jmp     .scan
.dot:
    test    ecx, ecx
    jz      .dot_next
    inc     dword [r8 + rcx*4]
    xor     ecx, ecx
.dot_next:
    inc     edx
    jmp     .scan
.end_scan:
    test    ecx, ecx
    jz      .greedy_init
    inc     dword [r8 + rcx*4]
.greedy_init:
    mov     r11d, r10d              ; len = 最大段长
    xor     r10d, r10d              ; ans = 0
.len_loop:
    cmp     r11d, 1
    jl      .done
    mov     r9d, dword [r8 + r11*4] ; 该长度的段数
    test    r9d, r9d
    jz      .next_len
    ; t = min(budget / (len+1), cnt[len])
    lea     ecx, [r11 + 1]
    mov     eax, esi
    xor     edx, edx
    div     ecx
    cmp     eax, r9d
    jle     .have_t
    mov     eax, r9d
.have_t:
    mov     ecx, eax
    imul    ecx, r11d
    add     r10d, ecx               ; ans += t * len
    lea     ecx, [r11 + 1]
    imul    ecx, eax
    sub     esi, ecx                ; budget -= t * (len+1)
    sub     r9d, eax                ; 剩余未修复的段
    test    esi, esi
    jz      .done
    add     dword [r8 + r11*4 - 4], r9d
.next_len:
    dec     r11d
    jmp     .len_loop
.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
