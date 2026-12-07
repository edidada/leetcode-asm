# 2571. Minimum Operations to Reduce an Integer to 0

[LeetCode](https://leetcode.com/problems/minimum-operations-to-reduce-an-integer-to-0/)

## 思路

每次操作可以加减一个 2 的幂，相当于在二进制上做加法/减法。从低位扫描：

- 当前位是 `1`：至少需要一次操作，答案加一；
- 若下一位也是 `1`：用 `+1` 制造进位，把一串连续的 `1` 合并成一次减法，效果更优；
- 然后右移一位继续处理。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
