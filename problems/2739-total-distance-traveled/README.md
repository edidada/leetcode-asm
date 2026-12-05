# 2739. Total Distance Traveled

[LeetCode](https://leetcode.com/problems/total-distance-traveled/)

## 思路

每行驶 5 升油的路程，就可以从备用油箱取 1 升，等价于剩余油量净减少 4 升、总消耗量增加 1 升。循环模拟直到剩余油量不足 5 升或备用油用完，最后总升数乘以 10 即为公里数。

## 复杂度

- 时间：O(mainTank)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
