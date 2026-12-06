# 1566. Detect Pattern of Length M Repeated K or More Times

[LeetCode](https://leetcode.com/problems/detect-pattern-of-length-m-repeated-k-or-more-times/)

## 思路

枚举模式起点 i，只需检查后续 `(k-1)*m` 个元素是否满足
`arr[i+j] == arr[i+j-m]`。全部满足则说明模式重复了至少 k 次。

## 复杂度

- 时间：O(n·m·k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
