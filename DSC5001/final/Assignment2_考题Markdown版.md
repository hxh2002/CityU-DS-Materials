# DSC5001: Statistical Machine Learning I

## Assignment 2

**Semester A, 2026/27****Total: 100 marks****Deadline: November 5, 2026**

> **原作业声明：AI USE IS NOT PERMITTED FOR THIS ASSIGNMENT. All answers, calculations, and explanations must be your own work.**
>
> 本文件前半部分整理 PDF 中的英文原题，后半部分为 AI 辅助生成的非官方学习解析，并非教师提供的标准答案。请遵守课程规定，不将这些解析作为本人独立完成的作业提交。

### Instructions 原题说明

- There are six questions. Answer all six.
- Questions 1, 3, and 5 emphasize calculation and application (50 marks).
- Questions 2, 4, and 6 emphasize derivation and proof (50 marks).
- Questions 1–2 cover Week 5 (nonlinear regression and splines); Questions 3–4 cover Week 7 (local smoothing and Gaussian processes); Questions 5–6 cover Week 8 (classification).
- This is a written assignment. No programming or coding submission is required.
- Show the essential calculations, derivations, and reasoning. Unsupported numerical answers may receive limited credit.
- Use methods from the lectures and tutorials. Any additional mathematical facts needed for a proof are stated in the relevant question. Use natural logarithms and give non-exact numerical results to at least three decimal places.
- Submit your own work. Handwritten solutions must be scanned, not photographed. Typed mathematics must use proper equation formatting.

| Question |  1 |  2 |  3 |  4 |  5 |  6 | Total |
| :------- | -: | -: | -: | -: | -: | -: | ----: |
| Marks    | 15 | 15 | 15 | 20 | 20 | 15 |   100 |

---

## Question 1: Polynomial Fits and Generalization [15 marks]

A regression study uses the five training observations

$$
x=(-3,-1,0,1,3),\qquad y=(9,2,1,4,11).
$$

Consider a linear model and a quadratic model, both fitted by ordinary least squares (OLS):

$$
M_1:f_1(x)=a_0+a_1x,\qquad M_2:f_2(x)=b_0+b_1x+b_2x^2.
$$

**(a)** Construct the two design matrices. For the quadratic model, compute $X_2^\top X_2$ and $X_2^\top y$. **[3 marks]**

**(b)** Obtain the OLS coefficient estimates for both models, showing the equations used to solve for the coefficients. **[5 marks]**

**(c)** Compute the training residual sum of squares (RSS) of both fits. Explain, using the relationship between the two model spaces, why quadratic OLS can never have larger training RSS than linear OLS on the same data. **[3 marks]**

**(d)** Two independent held-out observations are

$$
(x_{\mathrm{val}},y_{\mathrm{val}})=(1.5,4.5),\qquad(-1.5,5.5).
$$

Without refitting, calculate the mean squared validation error for each model. Select the model favored by these two observations and explain why this does not establish which model is universally better. **[4 marks]**

---

## Question 2: A Cubic Spline with Two Knots [15 marks]

A curve is represented by a cubic regression spline with knots at $\xi_1=1$ and $\xi_2=3$:

$$
s(x)=1+2x+x^2+\gamma_1(x-1)_+^3+\gamma_2(x-3)_+^3,\qquad (u)_+=\max(u,0).
$$

The coefficients $\gamma_1$ and $\gamma_2$ are unknown. Two measured values used to determine them are

$$
s(2)=11,\qquad s(4)=78.
$$

**(a)** Use the two values to solve for $\gamma_1$ and $\gamma_2$. Explain why the observation at $x=2$ does not depend on $\gamma_2$. **[4 marks]**

**(b)** Write the resulting $s(x)$ as an explicit polynomial on each of the three intervals $x\le1$, $1<x\le3$, and $x>3$. **[4 marks]**

**(c)** Prove that $s$, $s'$, and $s''$ are continuous at both knots. Compute the jump in the third derivative $s'''$ from left to right at each knot. **[5 marks]**

**(d)** Explain which part of the input range changes if $\gamma_2$ is altered while $\gamma_1$ is fixed. Contrast this with changing $\gamma_1$. **[2 marks]**

---

## Question 3: Kernel and Local Linear Regression [15 marks]

Five observations are available:

$$
x=(0,1,2,3,4),\qquad y=(1,3,2,6,8).
$$

Predict at $x_0=1$ using the triangular kernel with bandwidth $h=3$:

$$
K(u)=\max(1-|u|,0),\qquad w_i=K\left(\frac{x_i-x_0}{h}\right).
$$

For local constant regression, let $\alpha_i=w_i/\sum_jw_j$. For local linear regression, fit $y_i\approx a+b(x_i-x_0)$ using these same weights.

**(a)** Compute the raw and normalized kernel weights, the Nadaraya–Watson prediction, and the effective sample size $n_{\mathrm{eff}}=1/\sum_i\alpha_i^2$. **[5 marks]**

**(b)** Write $u_i=x_i-x_0$. Form the $2\times2$ weighted normal equations for the local linear fit, solve for $(\hat a,\hat b)$, and give the prediction at $x_0$. **[5 marks]**

**(c)** Omit the observation $(x,y)=(1,3)$ without changing the bandwidth or kernel. Compute the leave-one-out local constant prediction at $x=1$ and the squared prediction error. **[2 marks]**

**(d)** Now replace every response with $y_i'=y_i+2(x_i-x_0)$. Without solving another set of normal equations, show why the local linear prediction at $x_0$ is unchanged. Calculate how much the local constant prediction changes. **[3 marks]**

---

## Question 4: Deriving a Gaussian Process Update [20 marks]

Let $f$ follow a zero-mean Gaussian process. We observe one noisy response

$$
Y_1=f(x_1)+\varepsilon_1,\qquad\varepsilon_1\sim\mathcal N(0,\tau^2),
$$

where $\varepsilon_1$ is independent of $f$. At a target $x_*$, write $F_*=f(x_*)$ and define

$$
\operatorname{Var}(f(x_1))=v_1>0,\qquad
\operatorname{Var}(F_*)=v_*>0,\qquad
\operatorname{Cov}(f(x_1),F_*)=c.
$$

Assume $\tau^2\ge0$, $v_1+\tau^2>0$, and a valid joint Gaussian model. You may use: linear transformations of jointly Gaussian variables are jointly Gaussian, and jointly Gaussian scalar variables with zero covariance are independent.

**(a)** Derive the covariance matrix of $(Y_1,F_*)^\top$, explicitly accounting for observation noise. **[3 marks]**

**(b)** Define

$$
A=\frac{c}{v_1+\tau^2},\qquad Z=F_*-AY_1.
$$

Show that $\operatorname{Cov}(Z,Y_1)=0$ and compute $\operatorname{Var}(Z)$. Justify the independence of $Z$ and $Y_1$. **[7 marks]**

**(c)** Use $F_*=AY_1+Z$ to derive the conditional mean and variance of $F_*$ given $Y_1=y_1$. Prove that the posterior variance cannot exceed $v_*$ and explain the effect of increasing $\tau^2$ while $v_1,v_*,c$ stay fixed. **[6 marks]**

**(d)** For $v_1=v_*=1$, $c=3/4$, $\tau^2=1/4$, and $y_1=2$, calculate the posterior mean and variance of $F_*$ and the variance of a new response $Y_*=F_*+\varepsilon_*$, with independent $\varepsilon_*\sim\mathcal N(0,\tau^2)$. **[4 marks]**

---

## Question 5: Gaussian Discriminant Decisions [20 marks]

A binary classifier uses a scalar measurement $X$ and labels $Y\in\{0,1\}$. The class priors and conditional distributions are

$$
\pi_0=\frac14,\qquad\pi_1=\frac34,\qquad
X\mid Y=0\sim\mathcal N(1,1),\qquad X\mid Y=1\sim\mathcal N(4,9).
$$

For a one-dimensional Gaussian model, use the class score

$$
\delta_k(x)=-\frac12\log\sigma_k^2-\frac{(x-\mu_k)^2}{2\sigma_k^2}+\log\pi_k,
$$

where $\mu_k,\sigma_k^2$, and $\pi_k$ are class $k$'s mean, variance, and prior. Assume equal misclassification costs unless stated otherwise.

**(a)** Derive $\Delta(x)=\delta_1(x)-\delta_0(x)$. Compute the posterior probabilities $P(Y=1\mid X=x)$ at $x=0$ and $x=3$. **[6 marks]**

**(b)** Solve $\Delta(x)=0$ for all QDA decision boundaries. Identify the intervals where the equal-cost classifier chooses each class. **[5 marks]**

**(c)** Replace the class-specific variances with one shared variance $\sigma^2=5$, keeping the same means and priors. Derive the LDA decision threshold under equal costs. **[4 marks]**

**(d)** Return to the original QDA model. Suppose a false positive costs 1, a false negative costs 4, and a correct decision costs 0. Derive the posterior-probability decision threshold, decide the class at $x=0$, and explain why it differs from the equal-cost decision. **[5 marks]**

---

## Question 6: Logistic Loss and Convexity [15 marks]

For binary labels $y_i\in\{0,1\}$ and scalar inputs $x_i\in\mathbb R$, consider logistic regression

$$
z_i=\beta_0+\beta_1x_i,\qquad p_i=\sigma(z_i)=\frac{1}{1+e^{-z_i}},
$$

with summed cross-entropy loss

$$
L(\beta_0,\beta_1)=-\sum_{i=1}^n\left[y_i\log p_i+(1-y_i)\log(1-p_i)\right].
$$

For part (c), you may use the calculus criterion: a twice-differentiable function is convex if its Hessian (the matrix of second partial derivatives) is positive semidefinite, meaning $u^\top Hu\ge0$ for every $u$.

**(a)** Differentiate the sigmoid and show that $\sigma'(z)=\sigma(z)[1-\sigma(z)]$. **[2 marks]**

**(b)** Starting from the given cross-entropy, derive $\partial L/\partial\beta_0$ and $\partial L/\partial\beta_1$. Show the chain-rule argument. **[5 marks]**

**(c)** Derive the $2\times2$ Hessian of $L$. Prove it is positive semidefinite by computing $u^\top\nabla^2L\,u$ for an arbitrary $u\in\mathbb R^2$, and state what this means for the training objective. **[5 marks]**

**(d)** Add an $L_2$ penalty only to the slope: $L_\lambda=L+\lambda\beta_1^2/2$, with $\lambda=1$. For two observations $(x_1,y_1)=(-1,0)$ and $(x_2,y_2)=(2,1)$, start from $(\beta_0,\beta_1)=(0,0)$. Compute one gradient-descent update of $L_\lambda$ using learning rate $\rho=1/4$. **[3 marks]**

---

# Worked Solutions（学习解析）

> Unofficial, AI-assisted study notes—not official answers. Follow the course rules; do not submit these notes as your own independent work. Use natural logarithms, retain exact fractions, and report non-exact results to at least three decimal places.（以下为 AI 辅助生成的非官方学习解析，并非标准答案。请遵守课程规定，不得将其作为本人独立完成的作业提交。使用自然对数，保留精确分数，非精确结果至少保留三位小数。）

## Question 1: Polynomial Fits and Generalization（第1题：多项式拟合与泛化）

### (a) Design matrices（设计矩阵）

**1. Use the bases $(1,x)$ and $(1,x,x^2)$.（使用一次与二次多项式基。）**

$$
X_1=\begin{bmatrix}
1&-3\\1&-1\\1&0\\1&1\\1&3
\end{bmatrix},\qquad
X_2=\begin{bmatrix}
1&-3&9\\1&-1&1\\1&0&0\\1&1&1\\1&3&9
\end{bmatrix}.
$$

**2. Compute the sums and matrix products.（计算汇总量与矩阵乘积。）**

$$
\sum x_i=0,\quad\sum x_i^2=20,\quad\sum x_i^3=0,\quad\sum x_i^4=164,
$$

$$
\sum y_i=27,\quad\sum x_iy_i=8,\quad\sum x_i^2y_i=186.
$$

$$
\boxed{X_2^\top X_2=\begin{bmatrix}5&0&20\\0&20&0\\20&0&164\end{bmatrix}},\qquad
\boxed{X_2^\top y=\begin{bmatrix}27\\8\\186\end{bmatrix}}.
$$

### (b) OLS coefficients（最小二乘系数）

**1. Solve the linear normal equations.（求解线性模型的正规方程。）**

$$
X_1^\top X_1\hat a=X_1^\top y
\quad\Rightarrow\quad
\begin{bmatrix}5&0\\0&20\end{bmatrix}
\begin{bmatrix}\hat a_0\\\hat a_1\end{bmatrix}
=\begin{bmatrix}27\\8\end{bmatrix}.
$$

$$
\boxed{\hat a_0=\frac{27}{5}=5.400,\quad\hat a_1=\frac{2}{5}=0.400},\qquad
\boxed{\hat f_1(x)=5.4+0.4x}.
$$

**2. Solve the quadratic normal equations by elimination.（消元求解二次模型的正规方程。）**

$$
5\hat b_0+20\hat b_2=27,\qquad
20\hat b_1=8,\qquad
20\hat b_0+164\hat b_2=186.
$$

$$
(20\hat b_0+164\hat b_2)-4(5\hat b_0+20\hat b_2)=186-108
\Rightarrow84\hat b_2=78.
$$

$$
\boxed{\hat b_0=\frac{59}{35}\approx1.686,\quad
\hat b_1=\frac{2}{5}=0.400,\quad
\hat b_2=\frac{13}{14}\approx0.929},
$$

$$
\boxed{\hat f_2(x)=\frac{59}{35}+\frac{2}{5}x+\frac{13}{14}x^2}.
$$

**Tip: OLS requires linearity in the coefficients, not in $x$.（提示：OLS 要求对系数线性，而非对输入线性。）**

### (c) Training RSS（训练残差平方和）

**1. Compute $e_i=y_i-\hat f(x_i)$ and sum the squared residuals.（逐点计算残差并求平方和。）**

| Input（输入）$x_i$ | Response（响应）$y_i$ | Linear fit（线性拟合）$\hat f_1$ | Linear residual（线性残差） | Quadratic fit（二次拟合）$\hat f_2$ | Exact quadratic residual（精确二次残差） |
| -------------------: | ----------------------: | ---------------------------------: | --------------------------: | ------------------------------------: | ---------------------------------------: |
|               $-3$ |                       9 |                              4.200 |                       4.800 |                                 8.843 |                        $\frac{11}{70}$ |
|               $-1$ |                       2 |                              5.000 |                  $-3.000$ |                                 2.214 |                       $-\frac{15}{70}$ |
|                    0 |                       1 |                              5.400 |                  $-4.400$ |                                 1.686 |                       $-\frac{48}{70}$ |
|                    1 |                       4 |                              5.800 |                  $-1.800$ |                                 3.014 |                        $\frac{69}{70}$ |
|                    3 |                      11 |                              6.600 |                       4.400 |                                11.243 |                       $-\frac{17}{70}$ |

$$
\boxed{RSS_1=4.8^2+(-3)^2+(-4.4)^2+(-1.8)^2+4.4^2=74},
$$

$$
\boxed{RSS_2=\frac{11^2+15^2+48^2+69^2+17^2}{70^2}
=\frac{11}{7}\approx1.571}.
$$

**2. Use nesting: setting $b_2=0$ recovers every linear fit.（利用嵌套性：令二次项系数为零即可重现任何线性拟合。）**

$$
\operatorname{span}\{1,x\}\subseteq\operatorname{span}\{1,x,x^2\},
$$

$$
\min_{b_0,b_1,b_2}\sum_i(y_i-b_0-b_1x_i-b_2x_i^2)^2
\le\min_{a_0,a_1}\sum_i(y_i-a_0-a_1x_i)^2.
$$

Minimizing the same RSS over a larger space cannot increase the minimum.（在更大的模型空间内最小化同一 RSS，最小值不可能增大。）

### (d) Validation error（验证误差）

**1. Predict without refitting and average the squared errors.（不重新拟合，直接预测并平均平方误差。）**

| Input（输入） | Truth（真实值） | Linear prediction（线性预测） | Linear squared error（线性平方误差） | Quadratic prediction（二次预测） | Quadratic squared error（二次平方误差） |
| ------------: | --------------: | ----------------------------: | -----------------------------------: | -------------------------------: | --------------------------------------: |
|           1.5 |             4.5 |                         6.000 |                                2.250 |                            4.375 |                                0.015625 |
|      $-1.5$ |             5.5 |                         4.800 |                                0.490 |                            3.175 |                                5.405625 |

$$
\boxed{MSE_{\mathrm{val},1}=\frac{2.25+0.49}{2}=1.370},
$$

$$
\boxed{MSE_{\mathrm{val},2}=\frac{0.015625+5.405625}{2}=2.710625\approx2.711}.
$$

**2. Select the linear model for these two observations only.（仅就这两个验证点选择线性模型。）**

Two points give a noisy estimate of generalization error; input locations, noise, and the data distribution matter. Lower training RSS does not ensure lower validation MSE.（两个点对泛化误差的估计波动较大，还受输入位置、噪声和数据分布影响。训练 RSS 较低不保证验证 MSE 较低。）

**Variation: Training RSS is non-increasing only for nested, unregularized OLS fits; always validate using the fitted training coefficients.（变式：训练 RSS 不增适用于嵌套的无正则 OLS；验证时始终使用训练所得系数。）**

---

## Question 2: A Cubic Spline with Two Knots（第2题：双结点三次样条）

### (a) Solve the coefficients（求解系数）

**1. Substitute $x=2$ to obtain $\gamma_1$.（代入第一个测量点求系数。）**

$$
(2-1)_+^3=1,\quad(2-3)_+^3=0,\qquad
11=1+2\cdot2+2^2+\gamma_1=9+\gamma_1
\Rightarrow\boxed{\gamma_1=2}.
$$

The second basis function is zero for $x\le3$, so $s(2)$ does not depend on $\gamma_2$.（第二个基函数在结点及其左侧为零，因此第一个测量值不依赖第二个系数。）

**2. Substitute $x=4$ to obtain $\gamma_2$.（代入第二个测量点求另一系数。）**

$$
78=1+2\cdot4+4^2+2(4-1)^3+\gamma_2(4-3)^3
=25+54+\gamma_2
\Rightarrow\boxed{\gamma_2=-1}.
$$

### (b) Piecewise polynomials（分段多项式）

**1. Expand each active truncated power.（展开各区间内非零的截断幂项。）**

$$
s(x)=1+2x+x^2+2(x-1)_+^3-(x-3)_+^3,
$$

$$
2(x-1)^3=2x^3-6x^2+6x-2,\qquad
-(x-3)^3=-x^3+9x^2-27x+27.
$$

$$
\boxed{s(x)=\begin{cases}
1+2x+x^2,&x\le1,\\
2x^3-5x^2+8x-1,&1<x\le3,\\
x^3+4x^2-19x+26,&x>3.
\end{cases}}
$$

**2. Check both measurements.（核对两个测量值。）**

$$
s(2)=16-20+16-1=11,\qquad s(4)=64+64-76+26=78.
$$

### (c) Continuity and third-derivative jumps（连续性与三阶导数跳跃）

**1. Differentiate on the open intervals.（在各开区间内求导。）**

$$
s'(x)=\begin{cases}
2+2x,&x<1,\\
6x^2-10x+8,&1<x<3,\\
3x^2+8x-19,&x>3,
\end{cases}\qquad
s''(x)=\begin{cases}
2,&x<1,\\
12x-10,&1<x<3,\\
6x+8,&x>3.
\end{cases}
$$

**2. Match the values and one-sided derivatives at both knots.（核对两个结点处的函数值与单侧导数。）**

| Knot（结点） | Function values（函数值）$s(\xi^-)=s(\xi^+)$ | First derivatives（一阶导数）$s'(\xi^-)=s'(\xi^+)$ | Second derivatives（二阶导数）$s''(\xi^-)=s''(\xi^+)$ |
| :----------: | :--------------------------------------------: | :--------------------------------------------------: | :-----------------------------------------------------: |
|  $\xi=1$  |                    $4=4$                    |                       $4=4$                       |                         $2=2$                         |
|  $\xi=3$  |                   $32=32$                   |                      $32=32$                      |                        $26=26$                        |

The knot values equal these limits. Matching first derivatives makes $s$ differentiable; matching second derivatives makes $s'$ differentiable. Hence $s,s',s''$ are continuous and $s\in C^2$.（结点取值等于左右极限。一阶导数匹配保证函数可微，二阶导数匹配保证一阶导数可微，因此函数及前两阶导数均连续。）

**3. Subtract left limits from right limits of $s'''$.（计算三阶导数右极限减左极限。）**

$$
s'''(x)=\begin{cases}0,&x<1,\\12,&1<x<3,\\6,&x>3.\end{cases}
$$

$$
\boxed{\text{jump at }1=12-0=12=6\gamma_1},\qquad
\boxed{\text{jump at }3=6-12=-6=6\gamma_2}.
$$

**Tip: These are one-sided limits; nonzero jumps mean $s'''$ does not exist at the knots.（提示：这里使用单侧极限；跳跃非零表示结点处三阶导数不存在。）**

### (d) Effects of coefficient changes（系数变化的影响范围）

**1. Change one coefficient while fixing the other.（固定一个系数，改变另一个。）**

$$
\Delta s(x)=\Delta\gamma_2(x-3)_+^3
\quad\text{or}\quad
\Delta s(x)=\Delta\gamma_1(x-1)_+^3.
$$

Changing $\gamma_2$ affects only $x>3$; changing $\gamma_1$ affects all $x>1$, including both the middle and right intervals. Values at and left of the relevant knot stay unchanged. The original measurements need not remain satisfied.（改变第二个系数仅影响第二个结点右侧；改变第一个系数影响第一个结点右侧的中间及最右区间。相应结点及其左侧不变，此处不要求继续满足原测量约束。）

**Variation: A term $\gamma(x-\xi)_+^3$ has third-derivative jump $6\gamma$ and affects the entire right side, unlike a compactly supported B-spline basis.（变式：三次截断幂项的三阶导数跳跃为系数的六倍，影响整个结点右侧，不同于紧支撑的 B-spline 基。）**

---

## Question 3: Kernel and Local Linear Regression（第3题：核回归与局部线性回归）

### (a) Weights, prediction, and effective sample size（权重、预测与有效样本量）

**1. Compute offsets, raw weights, and normalized weights.（计算偏移量、原始权重及归一化权重。）**

$$
u_i=x_i-x_0,\qquad
w_i=\max\left(1-\frac{|u_i|}{3},0\right),\qquad
\alpha_i=\frac{w_i}{\frac{8}{3}}=\frac{3w_i}{8}.
$$

| Input（输入）$x_i$ | Response（响应）$y_i$ | Offset（偏移）$u_i$ | Scaled offset（标准化偏移）$\frac{u_i}{h}$ | Raw weight（原始权重）$w_i$ | Normalized weight（归一化权重）$\alpha_i$ |
| -------------------: | ----------------------: | --------------------: | -------------------------------------------: | ----------------------------: | ------------------------------------------: |
|                    0 |                       1 |                $-1$ |                             $-\frac{1}{3}$ |               $\frac{2}{3}$ |                             $\frac{1}{4}$ |
|                    1 |                       3 |                     0 |                                            0 |                             1 |                             $\frac{3}{8}$ |
|                    2 |                       2 |                     1 |                              $\frac{1}{3}$ |               $\frac{2}{3}$ |                             $\frac{1}{4}$ |
|                    3 |                       6 |                     2 |                              $\frac{2}{3}$ |               $\frac{1}{3}$ |                             $\frac{1}{8}$ |
|                    4 |                       8 |                     3 |                                            1 |                             0 |                                           0 |

**2. Compute the weighted mean and effective sample size.（计算加权均值与有效样本量。）**

$$
\sum_iw_i=\frac{8}{3},\qquad\sum_iw_iy_i=\frac{2}{3}+3+\frac{4}{3}+2=7,
$$

$$
\boxed{\hat f_{\mathrm{NW}}(1)=\frac{\sum_iw_iy_i}{\sum_iw_i}=\frac{21}{8}=2.625}.
$$

$$
\sum_i\alpha_i^2=\frac{1}{16}+\frac{9}{64}+\frac{1}{16}+\frac{1}{64}=\frac{9}{32},
\qquad\boxed{n_{\mathrm{eff}}=\frac{32}{9}\approx3.556}.
$$

**Tip: Effective sample size uses normalized weights; it need not equal 5 observations or 4 nonzero weights. The point at distance $h$ has zero weight.（提示：有效样本量使用归一化权重，不一定等于样本数5或非零权重点数4；距离恰为带宽的点权重为零。）**

### (b) Local linear regression（局部线性回归）

**1. Differentiate the weighted least-squares objective.（对加权最小二乘目标求导。）**

$$
Q(a,b)=\sum_iw_i(y_i-a-bu_i)^2,
$$

$$
\frac{\partial Q}{\partial a}=-2\sum_iw_i(y_i-a-bu_i)=0,\qquad
\frac{\partial Q}{\partial b}=-2\sum_iw_iu_i(y_i-a-bu_i)=0.
$$

$$
\begin{bmatrix}\sum w_i&\sum w_iu_i\\\sum w_iu_i&\sum w_iu_i^2\end{bmatrix}
\begin{bmatrix}\hat a\\\hat b\end{bmatrix}
=\begin{bmatrix}\sum w_iy_i\\\sum w_iu_iy_i\end{bmatrix}.
$$

**2. Insert the sums and solve.（代入汇总量并求解。）**

$$
\sum w_i=\frac{8}{3},\quad\sum w_iu_i=\frac{2}{3},\quad\sum w_iu_i^2=\frac{8}{3},
\quad\sum w_iy_i=7,\quad\sum w_iu_iy_i=\frac{14}{3}.
$$

$$
\begin{bmatrix}\frac{8}{3}&\frac{2}{3}\\[4pt]\frac{2}{3}&\frac{8}{3}\end{bmatrix}
\begin{bmatrix}\hat a\\\hat b\end{bmatrix}
=\begin{bmatrix}7\\[4pt]\frac{14}{3}\end{bmatrix}
\iff
\begin{cases}8\hat a+2\hat b=21,\\2\hat a+8\hat b=14.\end{cases}
$$

$$
\boxed{\hat a=\frac{7}{3}\approx2.333,\qquad\hat b=\frac{7}{6}\approx1.167}.
$$

**3. Evaluate at $u=0$: the prediction is the intercept.（在偏移量为零处求值，预测值就是截距。）**

$$
\boxed{\hat f_{\mathrm{LL}}(1)=\hat a=\frac{7}{3}\approx2.333}.
$$

### (c) Leave-one-out prediction（留一预测）

**1. Remove the contribution of $(1,3)$ and renormalize.（删去该点的贡献并重新归一化。）**

$$
\hat f_{-i,\mathrm{NW}}(1)=\frac{7-1\cdot3}{\frac{8}{3}-1}
=\frac{4}{\frac{5}{3}}=\boxed{\frac{12}{5}=2.400}.
$$

**2. Compare with the omitted response, 3.（与被留出点的真实响应3比较。）**

$$
\boxed{(3-2.4)^2=\frac{9}{25}=0.360}.
$$

**Tip: Deleting a normalized weight also requires renormalizing the remaining weights.（提示：删除归一化权重后，剩余权重必须重新归一化。）**

### (d) Adding a linear trend（添加线性趋势）

**1. Absorb the added trend into the local linear slope.（将新增线性趋势吸收到局部线性斜率中。）**

$$
y_i'=y_i+2u_i\quad\Rightarrow\quad
y_i'-a'-b'u_i=y_i-a'-(b'-2)u_i.
$$

The objectives correspond under $(a',b')=(a,b+2)$, so no new equations are needed. At $u=0$, the prediction is unchanged.（新旧目标通过截距不变、斜率加2一一对应，无需求解新方程；偏移为零处预测不变。）

$$
\boxed{\hat a'=\hat a=\frac{7}{3},\qquad\hat b'=\hat b+2=\frac{19}{6}}.
$$

**2. Compute the change in the local constant weighted mean.（计算局部常数加权均值的变化。）**

$$
\hat f'_{\mathrm{NW}}(1)-\hat f_{\mathrm{NW}}(1)
=2\sum_i\alpha_iu_i
=2\frac{\sum_iw_iu_i}{\sum_iw_i}
=2\frac{\frac{2}{3}}{\frac{8}{3}}=\boxed{\frac{1}{2}=0.500},
$$

$$
\boxed{\hat f'_{\mathrm{NW}}(1)=2.625+0.500=3.125}.
$$

**Variation: For $y_i'=y_i+c+du_i$, the local linear prediction increases by $c$ and slope by $d$; the local constant prediction increases by $c+d\sum_i\alpha_iu_i$. Recompute weights if the target or bandwidth changes.（变式：添加常数与线性趋势时，局部线性预测增加常数、斜率增加趋势系数；局部常数预测按加权偏移变化。目标点或带宽改变后须重算权重。）**

---

## Question 4: Deriving a Gaussian Process Update（第4题：高斯过程后验推导）

### (a) Joint covariance with observation noise（含观测噪声的联合协方差）

**1. Use zero means and independent noise.（利用零均值与噪声独立性。）**

$$
E[Y_1]=E[F_*]=0,\qquad
\operatorname{Var}(Y_1)=\operatorname{Var}(f(x_1))+\operatorname{Var}(\varepsilon_1)=v_1+\tau^2,
$$

$$
\operatorname{Cov}(Y_1,F_*)=\operatorname{Cov}(f(x_1),F_*)+
\operatorname{Cov}(\varepsilon_1,F_*)=c.
$$

**2. Assemble the joint Gaussian distribution.（组成联合高斯分布。）**

$$
\boxed{\begin{bmatrix}Y_1\\F_*\end{bmatrix}
\sim\mathcal N\left(\begin{bmatrix}0\\0\end{bmatrix},
\begin{bmatrix}v_1+\tau^2&c\\c&v_*\end{bmatrix}\right)}.
$$

**Tip: Noise increases the observation variance, not the prior variance of the latent target $F_*$.（提示：噪声增大观测方差，而非潜在目标的先验方差。）**

### (b) An independent residual（独立剩余项）

**1. Set $d=v_1+\tau^2>0$, $A=\frac{c}{d}$, and $Z=F_*-AY_1$; compute covariance.（定义剩余项并计算协方差。）**

$$
E[Z]=0,\qquad
\operatorname{Cov}(Z,Y_1)=\operatorname{Cov}(F_*,Y_1)-A\operatorname{Var}(Y_1)
=c-\frac{c}{d}d=\boxed{0}.
$$

**2. Expand the residual variance.（展开剩余项的方差。）**

$$
\begin{aligned}
\operatorname{Var}(Z)
&=\operatorname{Var}(F_*)+A^2\operatorname{Var}(Y_1)-2A\operatorname{Cov}(F_*,Y_1)\\
&=v_*+\frac{c^2}{d^2}d-2\frac{c}{d}c
=\boxed{v_*-\frac{c^2}{v_1+\tau^2}}.
\end{aligned}
$$

**3. Use joint Gaussianity to obtain independence.（利用联合高斯性推出独立。）**

$(Z,Y_1)$ is a linear transformation of the joint Gaussian vector $(Y_1,F_*)$. It is jointly Gaussian with zero covariance, hence $\boxed{Z\perp Y_1}$. Zero covariance alone is insufficient in general.（新向量是联合高斯向量的线性变换，仍为联合高斯；结合零协方差可推出独立。一般情况下，仅不相关不足以推出独立。）

### (c) Conditional moments and noise effects（条件矩与噪声影响）

**1. Condition the independent decomposition $F_*=AY_1+Z$.（对独立分解求条件分布。）**

Given $Y_1=y_1$, $Ay_1$ is fixed and the distribution of $Z$ is unchanged.（给定观测后，第一项为常数，独立剩余项的分布不变。）

$$
\boxed{E[F_*\mid Y_1=y_1]=\frac{c}{v_1+\tau^2}y_1},\qquad
\boxed{\operatorname{Var}(F_*\mid Y_1=y_1)=v_*-\frac{c^2}{v_1+\tau^2}}.
$$

$$
F_*\mid Y_1=y_1\sim\mathcal N\left(
\frac{c}{v_1+\tau^2}y_1,\ v_*-\frac{c^2}{v_1+\tau^2}\right).
$$

A zero posterior variance is allowed as a degenerate Gaussian.（后验方差可为零，对应退化高斯分布。）

**2. Bound the posterior variance.（证明后验方差的上下界。）**

$$
\operatorname{Var}(Z)\ge0,\qquad\frac{c^2}{v_1+\tau^2}\ge0
\quad\Rightarrow\quad
\boxed{0\le\operatorname{Var}(F_*\mid Y_1)\le v_*}.
$$

Equivalently, validity of the covariance matrix implies $c^2\le(v_1+\tau^2)v_*$.（等价地，有效协方差矩阵的半正定性给出相同下界。）

**3. Increase $\tau^2$ while fixing $v_1,v_*,c$ and, for the mean, $y_1$.（固定先验参数并增大噪声；比较均值时也固定观测值。）**

$$
\frac{\partial}{\partial\tau^2}\left(v_*-\frac{c^2}{v_1+\tau^2}\right)
=\frac{c^2}{(v_1+\tau^2)^2}\ge0.
$$

The variance increases strictly if $c\ne0$, while the mean magnitude $\frac{|cy_1|}{v_1+\tau^2}$ cannot increase. As $\tau^2\to\infty$, the mean tends to 0 and variance to $v_*$. If $c=0$, they remain 0 and $v_*$.（协方差非零时，后验方差严格增大，后验均值绝对值不增。噪声趋于无穷时，均值与方差分别趋于先验的零与先验方差；协方差为零时二者始终不变。）

### (d) Numerical posterior and new-response variance（数值后验与新响应方差）

**1. Substitute the parameters for the latent target.（代入参数计算潜在目标的后验。）**

$$
A=\frac{\frac{3}{4}}{1+\frac{1}{4}}=\frac{3}{5},\qquad
\boxed{E[F_*\mid Y_1=2]=\frac{3}{5}\cdot2=\frac{6}{5}=1.200},
$$

$$
\boxed{\operatorname{Var}(F_*\mid Y_1=2)
=1-\frac{\left(\frac{3}{4}\right)^2}{\frac{5}{4}}
=1-\frac{9}{20}=\frac{11}{20}=0.550}.
$$

**2. Add independent noise for a new response.（对新响应加上独立噪声方差。）**

$$
\boxed{\operatorname{Var}(Y_*\mid Y_1=2)=\frac{11}{20}+\frac{1}{4}=\frac{4}{5}=0.800}.
$$

**Variation: With nonzero prior means, center the observation; the posterior mean is $m_*+c(v_1+\tau^2)^{-1}(y_1-m_1)$. Derive it via the independent residual, and add noise only for a new response.（变式：先验均值非零时先中心化观测，后验均值如式。推导使用独立剩余项，新响应才额外加噪声方差。）**

---

## Question 5: Gaussian Discriminant Decisions（第5题：高斯判别决策）

### (a) Score difference and posterior probabilities（分数差与后验概率）

**1. Substitute the class parameters and cancel the constant terms.（代入两类参数并消去常数项。）**

$$
\delta_0(x)=-\frac{(x-1)^2}{2}+\log\frac{1}{4},\qquad
\delta_1(x)=-\frac{1}{2}\log9-\frac{(x-4)^2}{18}+\log\frac{3}{4},
$$

$$
-\frac{1}{2}\log9+\log\frac{\pi_1}{\pi_0}=-\log3+\log3=0.
$$

$$
\begin{aligned}
\Delta(x)&=\frac{(x-1)^2}{2}-\frac{(x-4)^2}{18}\\
&=\frac{9(x-1)^2-(x-4)^2}{18}
=\boxed{\frac{8x^2-10x-7}{18}}.
\end{aligned}
$$

**2. Convert posterior odds to probabilities and evaluate.（将后验优势比转为概率并代入求值。）**

$$
\frac{P(Y=1\mid X=x)}{P(Y=0\mid X=x)}=e^{\Delta(x)},\qquad
\boxed{p_1(x):=P(Y=1\mid X=x)=\frac{1}{1+e^{-\Delta(x)}}}.
$$

$$
\Delta(0)=-\frac{7}{18},\qquad
\boxed{p_1(0)=\frac{1}{1+e^{\frac{7}{18}}}\approx0.404},
$$

$$
\Delta(3)=\frac{72-30-7}{18}=\frac{35}{18},\qquad
\boxed{p_1(3)=\frac{1}{1+e^{-\frac{35}{18}}}\approx0.875}.
$$

### (b) QDA boundaries and decision regions（QDA 边界与分类区间）

**1. Solve $\Delta(x)=0$ for both boundaries.（求解分数差为零的两个边界。）**

$$
8x^2-10x-7=(2x+1)(4x-7)=0,
$$

$$
\boxed{x_-=\frac{5-\sqrt{81}}{8}=-\frac{1}{2}=-0.500,\qquad
x_+=\frac{5+\sqrt{81}}{8}=\frac{7}{4}=1.750}.
$$

**2. Use the sign of the upward-opening quadratic.（利用开口向上的二次函数判断符号。）**

Equal costs imply class 1 for $\Delta>0$ and class 0 for $\Delta<0$.（等代价时，分数差为正选类1，为负选类0。）

$$
\boxed{\hat Y(x)=\begin{cases}
1,&x<-\frac{1}{2}\ \text{or}\ x>\frac{7}{4},\\
0,&-\frac{1}{2}<x<\frac{7}{4}.
\end{cases}}
$$

At either boundary, both posterior probabilities are $\frac{1}{2}$; use any consistent tie rule.（两个边界处两类后验概率均为二分之一，采用一致的平局规则即可。）

**Tip: Class 1 has larger variance and can dominate both tails; QDA need not have only one boundary.（提示：类1方差更大，可在两侧尾部占优；QDA 不一定只有一个边界。）**

### (c) LDA with a shared variance（共享方差的 LDA）

**1. Cancel the shared variance term and expand the score difference.（消去共享方差项并展开分数差。）**

$$
\begin{aligned}
\Delta_{\mathrm{LDA}}(x)
&=\frac{(x-1)^2-(x-4)^2}{10}+\log3\\
&=\frac{6x-15}{10}+\log3
=\frac{3}{5}x-\frac{3}{2}+\log3.
\end{aligned}
$$

**2. Set the score difference to zero.（令分数差为零求阈值。）**

$$
\boxed{t_{\mathrm{LDA}}=\frac{5}{2}-\frac{5}{3}\log3\approx0.669}.
$$

The slope is positive: choose class 1 for $x>t_{\mathrm{LDA}}$, class 0 for $x<t_{\mathrm{LDA}}$, and either at equality.（斜率为正，阈值右侧选类1，左侧选类0，等号处平局。）

**Tip: Equal priors give midpoint 2.5; the larger class-1 prior shifts the threshold left.（提示：等先验时阈值为中点2.5；类1先验较大使阈值左移。）**

### (d) Unequal misclassification costs（不等误分类代价）

**1. Compare conditional risks for $p=P(Y=1\mid X=x)$.（用后验概率比较条件风险。）**

A false positive predicts 1 when the truth is 0; a false negative predicts 0 when the truth is 1.（假阳性是真实为0却预测1；假阴性是真实为1却预测0。）

$$
R(\text{predict }1\mid x)=1(1-p),\qquad
R(\text{predict }0\mid x)=4p.
$$

$$
1-p<4p\iff\boxed{p>\frac{1}{5}=0.200}
\iff\boxed{\Delta(x)>\log\frac{1}{4}=-\log4}.
$$

At equality either decision has the same risk.（等号处两个决策风险相同。）

**2. Apply the lower threshold at $x=0$.（在指定输入处应用较低阈值。）**

$$
p_1(0)\approx0.404>0.200\quad\Rightarrow\quad\boxed{\hat Y(0)=1},
$$

$$
R(1\mid0)\approx0.596,\qquad R(0\mid0)\approx1.616.
$$

Equal costs choose class 0 since $0.404<0.5$. A more costly false negative lowers the positive-class threshold to reduce missed positives.（等代价时因后验概率小于二分之一而选类0；假阴性代价较高使正类阈值降低，以减少漏报。）

**Variation: For positive costs, choose class 1 when the following equivalent conditions hold; priors are already included and must not be counted twice.（变式：代价均为正时，满足下列等价条件则选类1；先验已包含在后验或分数内，不可重复计算。）**

$$
p>\frac{C_{\mathrm{FP}}}{C_{\mathrm{FP}}+C_{\mathrm{FN}}}
\quad\Longleftrightarrow\quad
\Delta(x)>\log\frac{C_{\mathrm{FP}}}{C_{\mathrm{FN}}}.
$$

QDA uses class-specific variances and quadratic scores; LDA uses a shared variance and a linear score difference.（QDA 使用类特定方差与二次分数；LDA 使用共享方差，分数差为线性。）

---

## Question 6: Logistic Loss and Convexity（第6题：逻辑损失与凸性）

### (a) Sigmoid derivative（Sigmoid 导数）

**1. Differentiate and factor the result.（求导并将结果因式分解。）**

$$
\begin{aligned}
\sigma'(z)&=\frac{d}{dz}(1+e^{-z})^{-1}
=\frac{e^{-z}}{(1+e^{-z})^2}\\
&=\frac{1}{1+e^{-z}}\left(1-\frac{1}{1+e^{-z}}\right)
=\boxed{\sigma(z)[1-\sigma(z)]}.
\end{aligned}
$$

### (b) Cross-entropy gradient（交叉熵梯度）

**1. Differentiate the single-observation loss with respect to $p_i$.（对单点损失中的概率求导。）**

$$
\ell_i=-y_i\log p_i-(1-y_i)\log(1-p_i),
$$

$$
\frac{\partial\ell_i}{\partial p_i}
=-\frac{y_i}{p_i}+\frac{1-y_i}{1-p_i}
=\frac{p_i-y_i}{p_i(1-p_i)}.
$$

**2. Apply the chain rule through the sigmoid.（经过 Sigmoid 应用链式法则。）**

$$
\frac{\partial\ell_i}{\partial z_i}
=\frac{\partial\ell_i}{\partial p_i}\frac{\partial p_i}{\partial z_i}
=\frac{p_i-y_i}{p_i(1-p_i)}p_i(1-p_i)
=\boxed{p_i-y_i}.
$$

**3. Differentiate $z_i=\beta_0+\beta_1x_i$ and sum over observations.（对线性预测量求参数导数，再对样本求和。）**

$$
\frac{\partial z_i}{\partial\beta_0}=1,\qquad
\frac{\partial z_i}{\partial\beta_1}=x_i,
$$

$$
\boxed{\frac{\partial L}{\partial\beta_0}=\sum_{i=1}^n(p_i-y_i)},\qquad
\boxed{\frac{\partial L}{\partial\beta_1}=\sum_{i=1}^n(p_i-y_i)x_i}.
$$

**Tip: The loss is a sum, so do not divide these gradients by $n$.（提示：本题损失为总和，不要将梯度除以样本数。）**

### (c) Hessian and convexity（Hessian 与凸性）

**1. Differentiate the gradient to obtain the Hessian.（对梯度求导得到 Hessian。）**

$$
\frac{\partial p_i}{\partial\beta_0}=p_i(1-p_i),\qquad
\frac{\partial p_i}{\partial\beta_1}=p_i(1-p_i)x_i,
$$

$$
\boxed{\nabla^2L=
\begin{bmatrix}
\sum_i p_i(1-p_i)&\sum_i p_i(1-p_i)x_i\\
\sum_i p_i(1-p_i)x_i&\sum_i p_i(1-p_i)x_i^2
\end{bmatrix}}.
$$

**2. Write the Hessian as a weighted sum of outer products.（将 Hessian 写成加权外积之和。）**

$$
q_i=p_i(1-p_i)\ge0,\qquad
\nabla^2L=\sum_iq_i
\begin{bmatrix}1\\x_i\end{bmatrix}\begin{bmatrix}1&x_i\end{bmatrix}.
$$

**3. Test an arbitrary $u=(u_0,u_1)^\top\in\mathbb R^2$.（对任意二维向量验证半正定性。）**

$$
\begin{aligned}
u^\top\nabla^2L\,u
&=\sum_iq_i(u_0^2+2u_0u_1x_i+u_1^2x_i^2)\\
&=\boxed{\sum_i p_i(1-p_i)(u_0+u_1x_i)^2\ge0}.
\end{aligned}
$$

Each summand is nonnegative, so the Hessian is positive semidefinite and $\boxed{L\text{ is convex}}$. Every local minimum is global, and any finite stationary point is a global minimizer. Convexity alone ensures neither uniqueness nor existence of a finite minimizer; separable unregularized logistic regression may approach its infimum only as coefficients diverge.（各项非负，因此 Hessian 半正定，损失为凸函数。局部极小点均为全局最小点，有限驻点也是全局最小点；但凸性不保证唯一解或有限最小点存在，无正则的可分数据可能仅在系数发散时逼近下确界。）

### (d) One gradient step with a slope penalty（斜率正则化的一步梯度下降）

**1. Add the penalty gradient only to the slope.（仅对斜率加入正则项梯度。）**

$$
L_\lambda=L+\frac{\lambda}{2}\beta_1^2,\qquad\lambda=1,
$$

$$
\frac{\partial L_\lambda}{\partial\beta_0}=\sum_i(p_i-y_i),\qquad
\frac{\partial L_\lambda}{\partial\beta_1}=\sum_i(p_i-y_i)x_i+\lambda\beta_1.
$$

**2. Evaluate at $(\beta_0,\beta_1)=(0,0)$, giving $z_1=z_2=0$ and $p_1=p_2=\frac{1}{2}$.（在初始参数处计算，线性预测量为零，两个概率均为二分之一。）**

| Observation（观测） | Input（输入）$x_i$ | Label（标签）$y_i$ | Error（误差）$p_i-y_i$ | Slope contribution（斜率贡献）$(p_i-y_i)x_i$ |
| :-----------------: | -------------------: | -------------------: | -----------------------: | ---------------------------------------------: |
|          1          |               $-1$ |                    0 |          $\frac{1}{2}$ |                               $-\frac{1}{2}$ |
|          2          |                    2 |                    1 |         $-\frac{1}{2}$ |                                         $-1$ |

$$
\frac{\partial L_\lambda}{\partial\beta_0}=\frac{1}{2}-\frac{1}{2}=0,\qquad
\frac{\partial L_\lambda}{\partial\beta_1}=-\frac{1}{2}-1+1\cdot0=-\frac{3}{2}.
$$

**3. Update both parameters using the same old gradient and $\rho=\frac{1}{4}$.（使用同一旧参数处的梯度与给定学习率同步更新。）**

$$
\beta^{\mathrm{new}}=\beta^{\mathrm{old}}-\rho\nabla L_\lambda,
\qquad
\boxed{\beta_0^{\mathrm{new}}=0,\quad
\beta_1^{\mathrm{new}}=0-\frac{1}{4}\left(-\frac{3}{2}\right)=\frac{3}{8}=0.375}.
$$

The penalty gradient is zero only at this initial zero slope; it can affect later steps.（本次斜率初值为零，故正则梯度为零，但后续更新仍可能受其影响。）

**Variation: For mean cross-entropy, divide the data gradient by $n$; scale the penalty only as specified in the objective. The derivative of $\frac{\lambda\beta_1^2}{2}$ is $\lambda\beta_1$, and the intercept remains unpenalized.（变式：平均交叉熵的数据梯度除以样本数，正则项缩放以目标函数为准；半平方惩罚的导数为一次项，截距不受惩罚。）**

---

# Core Formulas and Answering Tips（核心公式与答题提醒）

| Topic（主题）                                  | Formula or result（公式或结论）                                                                               | Pitfall to avoid（应避免的错误）                                                                                                                             |
| :--------------------------------------------- | :------------------------------------------------------------------------------------------------------------ | :----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Polynomial OLS（多项式最小二乘）               | $X^\top X\hat\beta=X^\top y$                                                                                | Keep the intercept; coefficients remain linear.（保留截距；模型对系数仍线性。）                                                                              |
| Training vs validation（训练与验证）           | Nested OLS training RSS cannot increase; validation MSE may.（嵌套 OLS 的训练 RSS 不增，验证 MSE 可能增加。） | Do not refit on validation data or confuse RSS with MSE.（勿用验证数据重拟合或混淆 RSS 与 MSE。）                                                            |
| Cubic truncated-power spline（三次截断幂样条） | $\text{jump}=6\gamma$ for $\gamma(x-\xi)_+^3$                                                             | Use right minus left; the third derivative is not continuous.（右减左；三阶导数并不连续。）                                                                  |
| Kernel regression（核回归）                    | $\hat f(x_0)=\frac{\sum_iw_iy_i}{\sum_iw_i}$                                                                | Normalize again after leaving one out.（留一后重新归一化。）                                                                                                 |
| Effective sample size（有效样本量）            | $n_{\mathrm{eff}}=\frac{1}{\sum_i\alpha_i^2}$                                                               | Use normalized, not raw, weights.（使用归一化权重，而非原始权重。）                                                                                          |
| Local linear fit（局部线性拟合）               | Fit $y_i\approx a+b(x_i-x_0)$; predict $\hat a$.（按中心化输入拟合；预测为截距。）                        | Neither $\hat b$ nor $\hat a+\hat bx_0$ is the target prediction.（目标点预测不是斜率或未中心化表达式。）                                                |
| GP posterior（高斯过程后验）                   | $m_*=\frac{cy_1}{v_1+\tau^2}$, $V_*=v_*-\frac{c^2}{v_1+\tau^2}$                                           | Include noise; justify independence using joint Gaussianity.（计入噪声；用联合高斯性解释独立。）                                                             |
| New-response variance（新响应方差）            | $\operatorname{Var}(Y_*\mid Y_1)=V_*+\tau^2$                                                                | Distinguish latent values from noisy responses.（区分潜在函数值与带噪响应。）                                                                                |
| QDA and LDA（二次与线性判别）                  | $\Delta=\delta_1-\delta_0$; $p_1=\frac{1}{1+e^{-\Delta}}$                                                 | Keep priors and log variances; find every QDA root.（保留先验与方差对数项；求出全部 QDA 根。）                                                               |
| Unequal costs（不等代价）                      | $p_1>\frac{C_{\mathrm{FP}}}{C_{\mathrm{FP}}+C_{\mathrm{FN}}}$                                               | Do not swap false-positive and false-negative costs.（勿颠倒假阳性与假阴性代价。）                                                                           |
| Logistic gradient（逻辑回归梯度）              | $\nabla L=\sum_i(p_i-y_i)(1,x_i)^\top$                                                                      | Check signs and whether loss is a sum or a mean.（核对符号及损失为总和还是平均。）                                                                           |
| Logistic convexity（逻辑回归凸性）             | $u^\top\nabla^2L\,u=\sum_i p_i(1-p_i)(u_0+u_1x_i)^2\ge0$                                                    | Nonnegative diagonals alone do not prove PSD; convexity does not ensure a unique finite minimizer.（仅对角非负不足以证明半正定；凸性不保证唯一有限最小点。） |

1. **Calculations: List sums or weights, substitute, and retain exact fractions until the final rounding.（计算：先列汇总量或权重，再代公式，最后才舍入。）**
2. **Proofs: Start from the definitions, show key equalities, and state where independence, joint Gaussianity, or nonnegative squares are used.（证明：从定义出发，展示关键等式，注明独立性、联合高斯或非负平方等依据。）**
3. **Model judgments: Separate fit from generalization, latent targets from new responses, and posterior probabilities from decision costs; complexity or one local value is not enough.（模型判断：区分拟合与泛化、潜在目标与新响应、后验概率与决策代价；不能仅凭复杂度或单个局部数值下结论。）**
