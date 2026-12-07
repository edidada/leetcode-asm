# 2470. Number of Subarrays With LCM Equal to K

[LeetCode](https://leetcode.com/problems/number-of-subarrays-with-lcm-equal-to-k/)

## 思路

固定左端点，向右扩展子数组并维护当前 LCM。由于新增元素只会让 LCM
变大（成为原 LCM 的倍数），一旦 LCM 大于 `k` 就可以终止该左端点的枚举。
LCM 等于 `k` 时答案加一。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
