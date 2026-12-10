# LeetCode 1826. Faulty Sensor
# int badSensor(int *sensor1, int *sensor2, int n)
# 找到第一个不同的位置 i，之后检查两条错位一个元素的子序列：
# 若 sensor1[i+1..] 与 sensor2[i..] 相同，说明 sensor1 丢了一个数据点；
# 若 sensor1[i..] 与 sensor2[i+1..] 相同，说明 sensor2 丢了数据点。
#
# System V AMD64 ABI: rdi = sensor1, rsi = sensor2, edx = n, 返回值 eax

    .text
    .globl  badSensor
    .type   badSensor, @function
badSensor:
    leal    -1(%rdx), %r8d          # n - 1
    xorl    %ecx, %ecx              # i = 0

.Lbs_first_diff:
    cmpl    %r8d, %ecx
    jge     .Lbs_check
    movl    (%rdi,%rcx,4), %eax
    cmpl    (%rsi,%rcx,4), %eax
    jne     .Lbs_check
    incl    %ecx
    jmp     .Lbs_first_diff

.Lbs_check:
    cmpl    %r8d, %ecx
    jge     .Lbs_unknown
    movl    4(%rdi,%rcx,4), %eax    # sensor1[i + 1]
    cmpl    (%rsi,%rcx,4), %eax     # sensor2[i]
    jne     .Lbs_sensor1_bad
    movl    (%rdi,%rcx,4), %eax     # sensor1[i]
    cmpl    4(%rsi,%rcx,4), %eax    # sensor2[i + 1]
    jne     .Lbs_sensor2_bad
    incl    %ecx
    jmp     .Lbs_check

.Lbs_sensor1_bad:
    movl    $1, %eax
    ret

.Lbs_sensor2_bad:
    movl    $2, %eax
    ret

.Lbs_unknown:
    movl    $-1, %eax
    ret
    .size   badSensor, .-badSensor

    .section .note.GNU-stack,"",@progbits