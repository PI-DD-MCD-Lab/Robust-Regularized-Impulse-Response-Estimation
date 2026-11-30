numTests = 2;
outlierProb = [0 0.01 0.05 0.1]; 
outlierVarScale = 10.^(1:4); 
SNR = [1 10 100]; 

par = combvec(outlierProb, outlierVarScale, SNR); 
clear mdls time sigs
t1 = tic; 

now = datestr(clock, 'yy-mm-dd_HH-MM-SS');%时间戳 用于保存文件时命名
pool = gcp('nocreate');
if isempty(pool)
     pool = parpool([2 20]); 
end
mdls = cell(size(par,2),1);
time = cell(size(par,2),1);
sigs = cell(size(par,2),1);
fits = cell(size(par,2),1);
loglik = cell(size(par,2),1);
k_PSIS = cell(size(par,2),1);
%Main function in the following-batch_run2是主代码，对每组参数组合，调用函数batch_run2进行模拟实验
%numTests：每个组合运行的次数
%par(1,jj):当前的异常概率；par(2,jj):当前的异常方差；par(3,jj):当前信噪比
%'GM'：真实噪声类型为Gaussian-Mixture
%'off'：是否执行画图操作
for jj = 1:size(par, 2)
    [mdls{jj}, time{jj}, sigs{jj}, fits{jj}, loglik{jj}, k_PSIS{jj}] = batch_run2(numTests, par(1,jj), par(2,jj), par(3,jj), 'GM', false);
end
toc(t1); 
desc = {'True', 'LS non-regul.', 'LS regul', 'b regul', 'EM-t regul', 't regul'}; 
mdls = [];
save('-v7.3', sprintf('out/batchResults-%s.mat', now), 'mdls', 'time', 'sigs', 'fits', 'loglik', 'k_PSIS', 'par', 'desc', 'outlierProb','SNR','outlierVarScale','numTests'); 
delete(pool); 
