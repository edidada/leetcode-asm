# 1884. Egg Drop With 2 Eggs and N Floors

[LeetCode](https://leetcode.com/problems/egg-drop-with-2-eggs-and-n-floors/)

## 思路

第一次在某个楼层扔鸡蛋后，如果碎了，剩下的 1 个鸡蛋只能逐层测试；如果没碎，
还可以继续用 2 个鸡蛋测试更高楼层。为了让总次数为 `k` 时覆盖的楼层最多，
第一次应在第 `k` 层扔，之后依次递减，覆盖总楼层数为
`k + (k-1) + ... + 1 = k(k+1)/2`。

因此答案就是满足 `k(k+1)/2 >= n` 的最小 `k`，直接从小到大枚举即可。

## 复杂度

- 时间：O(sqrt(n))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
