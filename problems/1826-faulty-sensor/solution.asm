; LeetCode 1826. Faulty Sensor
; int badSensor(int *sensor1, int *sensor2, int n)
; 找到第一个不同的位置 i，之后检查两条"错位一个元素"的子序列：
; 若 sensor1[i+1..] 与 sensor2[i..] 相同，说明 sensor1 丢了一个数据点；
; 若 sensor1[i..] 与 sensor2[i+1..] 相同，说明 sensor2 丢了数据点。
;
; System V AMD64 ABI: rdi = sensor1, rsi = sensor2, edx = n, 返回值 eax

default rel

section .text
global badSensor
badSensor:
    lea     r8d, [rdx - 1]          ; n - 1
    xor     ecx, ecx                ; i = 0

.first_diff:
    cmp     ecx, r8d
    jge     .check
    mov     eax, dword [rdi + rcx*4]
    cmp     eax, dword [rsi + rcx*4]
    jne     .check
    inc     ecx
    jmp     .first_diff

.check:
    cmp     ecx, r8d
    jge     .unknown
    mov     eax, dword [rdi + rcx*4 + 4]   ; sensor1[i + 1]
    cmp     eax, dword [rsi + rcx*4]       ; sensor2[i]
    jne     .sensor1_bad
    mov     eax, dword [rdi + rcx*4]       ; sensor1[i]
    cmp     eax, dword [rsi + rcx*4 + 4]   ; sensor2[i + 1]
    jne     .sensor2_bad
    inc     ecx
    jmp     .check

.sensor1_bad:
    mov     eax, 1
    ret

.sensor2_bad:
    mov     eax, 2
    ret

.unknown:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
