# 420. Strong Password Checker

先统计缺哪几类字符 `missing`，并把长度 ≥3 的连续段长度按 `%3` 余数分类，`replace = Σ(len/3)` 为仅靠替换消除重复所需次数。

长度 < 6 时答案 `max(missing, 6-len)`。

长度 ≤ 20 时答案 `max(missing, replace)`。

长度 > 20 时先有 `del = len-20` 次必删：优先对余 0 段做 1 删（省 1 替换）、余 1 段做 2 删、其余每 3 删省 1 替换，之后答案 `del + max(missing, 剩余 replace)`。