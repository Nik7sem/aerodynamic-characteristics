% Поверочный аэродинамический расчет МиГ-23МЛ
clear; clc; close all;

%% 1. Исходные данные
IN.H            = 5000;
IN.M            = [0.6, 1.6];
IN.M_idx_sub    = [];

IN.x_bar_T      = 0.32;
IN.x_M_abs_m    = [];
IN.phi_st_perp  = -5.0;
IN.k_phi_par    = 0.72;
IN.alphas       = [0, 3, 6, 9];

IN.psi_kr       = -4.0;
IN.phi_kr       = 0.0;
IN.f_bar        = 0.02;

%  Настройки спорных мест методички (по умолчанию — физически точные)
IN.delta1_sign20   = +1;
IN.eta_mode_A      = 'full';
IN.cp_don_sub_mode = 'formula';
IN.vo_half_mode    = 'single';
IN.nose_vol_mode   = '2stage';
IN.eta_kr_long     = 1.0;
IN.eta_kr_ch7      = 1.0;

IN.GROUP.M      = [0.2, 0.4, 1.2, 1.4];
IN.GROUP.Cxa0   = [0.0225, 0.0212, 0.0558, 0.0475];
IN.GROUP.Cya_a  = [0.0830, 0.0870, 0.1044, 0.0805];
IN.GROUP.Kmax   = [12.20, 12.57, 5.18, 4.92];
IN.GROUP.A      = [0.0747, 0.0747, 0.1671, 0.2169];
IN.GROUP.xF     = [0.471, 0.472, 0.788, 0.815];

%% 2. Геометрия самолета
IN.L_f          = 15.200;
IN.L_nos1       = 2.960;
IN.L_nos2       = 3.760;
IN.d_nos_step   = 0.875;
IN.L_korm       = 0.000;
IN.d_f          = 1.700;
IN.d_vx         = 1.190;
IN.d_don        = 1.700;
IN.phi_vz       = 1.00;
IN.d_sopl_rel   = 0.90;

IN.l_w          = 14.000;
IN.b_0_base     = 3.090;
IN.b_b_base     = 2.800;
IN.b_k_w        = 1.045;
IN.b_b_str      = 3.940;
IN.b_0_full     = 5.370;
IN.chi_pk_w     = 18 + 37/60;
IN.chi_zk_w     = 2 + 57/60;
IN.c_bar        = 0.08;

IN.l_go         = 5.800;
IN.b_0_go       = 3.460;
IN.b_b_go       = 2.670;
IN.b_k_go       = 0.545;
IN.chi_pk_go    = 90 - (35 + 49/60);
IN.chi_zk_go    = 17 + 29/60;
IN.x_pk_b_go    = 6.720 + 5.480;

IN.l_kvo        = 2.100;
IN.b_b_vo       = 4.700;
IN.b_k_vo       = 0.805;
IN.chi_pk_vo    = 90 - (25 + 28/60);
IN.chi_zk_vo    = 10 + 45/60;

%% 3. Коэффициенты с графиков
IN.graf.Cya_pow15      = 0.03;
IN.graf.dM_kr_lam      = 0.000;
IN.graf.dM_kr_chi      = 0.012;

%  Глава 2
IN.graf.Cy_nos_cil_0   = [0.035, 0.043];
IN.graf.Cy_zat         = [0.035, 0.036];
IN.graf.Cya_kkr_dlam   = [0.0154, 0.0098];
IN.graf.Cya_kgo_dlam   = [0.0191, 0.0196];
IN.graf.K_a_kr         = [1.09, 1.09];
IN.graf.Kaa_kr         = [1.23, 1.15];
IN.graf.Kaa_go         = [1.61, 1.45];
IN.graf.KT_kr          = [0.98, 1.00];
IN.graf.KT_go          = [0.95, 0.92];
IN.graf.KT_vo          = [0.95, 0.92];
IN.graf.i_downwash     = [0.66, 0.00];
IN.graf.S_bar_prime_go = [1.00, 0.00];

%  Глава 3
IN.graf.dxF_dLnos      = [0.06, 0.165];
IN.graf.x_bar_F_kkr    = [0.25, 0.48];
IN.graf.x_bar_F_kgo    = [0.31, 0.47];

%  Глава 4
IN.graf.eta_lam_f      = 1.07;
IN.graf.twoCf_f        = [0.0041, 0.0036];
IN.graf.eta_M          = [0.97, 0.83];
IN.graf.lam2_Cx_nos    = [0.00, 0.23];
IN.graf.Cp_don_fig412  = [0.110, 0.265];
IN.graf.K_eta_don      = [1.00, 1.00];
IN.graf.eta_c          = 1.21;
IN.graf.twoCf_kr       = [0.0055, 0.00475];
IN.graf.twoCf_go       = [0.0056, 0.0048];
IN.graf.twoCf_vo       = [0.0051, 0.0044];
IN.graf.Cxa_vl_romb_kr = [0.0000, 0.0205];
IN.graf.Cxa_vl_romb_go = [0.0000, 0.0176];
IN.graf.Cxa_vl_romb_vo = [0.0000, 0.0142];
IN.graf.phi_vl_kr      = [0.00, 0.58];
IN.graf.phi_vl_go      = [0.00, 0.14];
IN.graf.phi_vl_vo      = [0.00, 0.03];
IN.graf.K_prof_vl      = 4/3;
IN.graf.K_int_mid      = 0.18;
IN.graf.K_int_hw       = 0.05;
IN.graf.K_drag_corr    = 1.05;
IN.graf.dCxa0_tech     = 0.003;
IN.graf.xi_CF_bar      = [0.00, 0.00];

%  Главы 6, 7 и 8
IN.graf.Kphi_dKphi_go  = 1.18;
IN.graf.Cya_vo_rad     = [1.91, 2.18];
IN.graf.Kaa_vo_fig211  = [1.92, 1.52];
IN.graf.x_bar_F_vo     = [0.35, 0.47];
IN.graf.k_i_kr         = -1.30;
IN.graf.k_i_go         = -0.12;
IN.graf.Cxa_min_fig83  = 0.00595;
IN.graf.da0_dCya_star  = -5.8;
IN.graf.Kphi_dKphi_kr  = 1.06;

%% 4. Атмосфера МСА
IN.M = IN.M(:)'; % приводим к вектору-строке
N_M  = length(IN.M);
if N_M < 1 || any(IN.M <= 0)
    error('Вектор IN.M должен содержать положительные числа Маха!');
end
if IN.H < 0 || IN.H > 28000
    error('Высота IN.H = %.1f м вне диапазона таблицы стандартной атмосферы (0..28000 м)!', IN.H);
end

vec_fields = {'Cy_nos_cil_0','Cy_zat','Cya_kkr_dlam','Cya_kgo_dlam','K_a_kr',...
              'Kaa_kr','Kaa_go','KT_kr','KT_go','KT_vo','i_downwash','S_bar_prime_go',...
              'dxF_dLnos','x_bar_F_kkr','x_bar_F_kgo','twoCf_f','eta_M',...
              'lam2_Cx_nos','Cp_don_fig412','K_eta_don','twoCf_kr','twoCf_go',...
              'twoCf_vo','Cxa_vl_romb_kr','Cxa_vl_romb_go','Cxa_vl_romb_vo',...
              'phi_vl_kr','phi_vl_go','phi_vl_vo','xi_CF_bar','Cya_vo_rad',...
              'Kaa_vo_fig211','x_bar_F_vo'};
for f = 1:length(vec_fields)
    val = IN.graf.(vec_fields{f});
    if isscalar(val)
        IN.graf.(vec_fields{f}) = repmat(val, 1, N_M);
    elseif length(val) ~= N_M
        error('Длина IN.graf.%s (%d) не совпадает с длиной IN.M (%d)! Задайте скаляр или вектор длины %d.', ...
              vec_fields{f}, length(val), N_M, N_M);
    else
        IN.graf.(vec_fields{f}) = val(:)';
    end
end

[OUT.atm.T, OUT.atm.p, OUT.atm.rho, OUT.atm.nu, OUT.atm.a] = isa_mai_table(IN.H);
OUT.V = IN.M * OUT.atm.a;

%% 5. Геометрия и M_кр (глава 1)
d2r = pi / 180;
r2d = 180 / pi;

OUT.g.L_nos    = IN.L_nos1 + IN.L_nos2;
OUT.g.L_cil    = IN.L_f - OUT.g.L_nos - IN.L_korm;
OUT.g.S_f      = pi * IN.d_f^2 / 4;
OUT.g.S_vx     = pi * IN.d_vx^2 / 4;
OUT.g.d_bar_vx = IN.d_vx / IN.d_f;
OUT.g.F_bar_vx = OUT.g.S_vx / OUT.g.S_f;
OUT.g.lam_f    = IN.L_f / IN.d_f;
OUT.g.lam_nos  = OUT.g.L_nos / IN.d_f;
OUT.g.lam_cil  = OUT.g.L_cil / IN.d_f;
OUT.g.eta_nos  = IN.d_vx / IN.d_f;
OUT.g.eta_korm = IN.d_don / IN.d_f;

z_b            = IN.d_f / 2;
z_k            = IN.l_w / 2;
tan_pk_w       = tan(IN.chi_pk_w * d2r);
tan_zk_w       = tan(IN.chi_zk_w * d2r);

OUT.g.x_zk_b       = OUT.g.L_nos + IN.b_b_str;
OUT.g.x_strake_tip = OUT.g.x_zk_b - IN.b_0_full;
OUT.g.x_pk_0_base  = OUT.g.x_zk_b - IN.b_0_base;
tan_str            = (IN.b_0_full - IN.b_b_str) / z_b;
OUT.g.chi_pk_str   = atan(tan_str) * r2d;

z_kink = (OUT.g.x_pk_0_base - OUT.g.x_strake_tip) / (tan_str - tan_pk_w);
x_kink = OUT.g.x_strake_tip + z_kink * tan_str;
b_kink = (OUT.g.x_zk_b + (z_kink - z_b) * tan_zk_w) - x_kink;
OUT.g.z_kink = z_kink;
OUT.g.b_kink = b_kink;

OUT.g.S_pf      = (IN.b_0_full + IN.b_b_str) * z_b;
S_str_exp       = (IN.b_b_str + b_kink) * (z_kink - z_b);
S_out           = (b_kink + IN.b_k_w) * (z_k - z_kink);
OUT.g.S_kkr     = S_str_exp + S_out;
OUT.g.S         = OUT.g.S_pf + OUT.g.S_kkr;
OUT.g.S_base    = 0.5 * (IN.b_0_base + IN.b_k_w) * IN.l_w;
OUT.g.l_kw      = IN.l_w - IN.d_f;
OUT.g.S_bar_kr  = OUT.g.S_kkr / OUT.g.S;
OUT.g.S_bar_f   = OUT.g.S_f / OUT.g.S;
OUT.g.lam       = IN.l_w^2 / OUT.g.S;
OUT.g.lam_kkr   = OUT.g.l_kw^2 / OUT.g.S_kkr;
OUT.g.eta_full  = IN.b_0_full / IN.b_k_w;
OUT.g.eta_base  = IN.b_0_base / IN.b_k_w;
OUT.g.eta_kkr   = IN.b_b_str / IN.b_k_w;

bA0   = (2/3) * (IN.b_0_full + IN.b_b_str - (IN.b_0_full * IN.b_b_str) / (IN.b_0_full + IN.b_b_str));
zA0   = ((IN.b_0_full + 2 * IN.b_b_str) / (IN.b_0_full + IN.b_b_str)) * (z_b / 3);
xpk0  = OUT.g.x_strake_tip + zA0 * tan_str;

bA1e  = (2/3) * (IN.b_b_str + b_kink - (IN.b_b_str * b_kink) / (IN.b_b_str + b_kink));
zA1e  = z_b + ((IN.b_b_str + 2 * b_kink) / (IN.b_b_str + b_kink)) * ((z_kink - z_b) / 3);
xpk1e = OUT.g.L_nos + (zA1e - z_b) * tan_str;

bA2   = (2/3) * (b_kink + IN.b_k_w - (b_kink * IN.b_k_w) / (b_kink + IN.b_k_w));
zA2   = z_kink + ((b_kink + 2 * IN.b_k_w) / (b_kink + IN.b_k_w)) * ((z_k - z_kink) / 3);
xpk2  = x_kink + (zA2 - z_kink) * tan_pk_w;

OUT.g.b_A        = (bA0 * OUT.g.S_pf + bA1e * S_str_exp + bA2 * S_out) / OUT.g.S;
OUT.g.z_A        = (zA0 * OUT.g.S_pf + zA1e * S_str_exp + zA2 * S_out) / OUT.g.S;
OUT.g.x_pk_CAX   = (xpk0 * OUT.g.S_pf + xpk1e * S_str_exp + xpk2 * S_out) / OUT.g.S;
OUT.g.x_A        = OUT.g.x_pk_CAX - OUT.g.x_strake_tip;

OUT.g.b_A_kkr    = (bA1e * S_str_exp + bA2 * S_out) / OUT.g.S_kkr;
OUT.g.z_A_kkr    = (zA1e * S_str_exp + zA2 * S_out) / OUT.g.S_kkr;
OUT.g.x_pk_CAX_w = (xpk1e * S_str_exp + xpk2 * S_out) / OUT.g.S_kkr;

OUT.g.chi_05_w   = atan(0.5 * (tan_pk_w + tan_zk_w)) * r2d;
OUT.g.chi_025_w  = atan(0.75 * tan_pk_w + 0.25 * tan_zk_w) * r2d;

OUT.g.l_kgo       = IN.l_go - IN.d_f;
OUT.g.S_go_full   = 0.5 * (IN.b_0_go + IN.b_k_go) * IN.l_go;
OUT.g.S_kgo       = 0.5 * (IN.b_b_go + IN.b_k_go) * OUT.g.l_kgo;
OUT.g.S_pf_go     = max(0, OUT.g.S_go_full - OUT.g.S_kgo);
OUT.g.S_bar_go    = OUT.g.S_kgo / OUT.g.S;
OUT.g.lam_kgo     = OUT.g.l_kgo^2 / OUT.g.S_kgo;
OUT.g.eta_kgo     = IN.b_b_go / IN.b_k_go;
OUT.g.b_A_kgo     = (2/3) * (IN.b_b_go + IN.b_k_go - (IN.b_b_go * IN.b_k_go) / (IN.b_b_go + IN.b_k_go));
OUT.g.z_A_kgo     = ((IN.b_b_go + 2 * IN.b_k_go) / (IN.b_b_go + IN.b_k_go)) * (OUT.g.l_kgo / 6);
OUT.g.chi_05_go   = atan(0.5 * (tan(IN.chi_pk_go * d2r) + tan(IN.chi_zk_go * d2r))) * r2d;
OUT.g.x_pk_CAX_go = IN.x_pk_b_go + OUT.g.z_A_kgo * tan(IN.chi_pk_go * d2r);

OUT.g.S_kvo     = 0.5 * (IN.b_b_vo + IN.b_k_vo) * IN.l_kvo;
OUT.g.S_pf_vo   = 0.5 * IN.d_f * IN.b_b_vo;
OUT.g.S_bar_vo  = OUT.g.S_kvo / OUT.g.S;
OUT.g.lam_kvo   = (2 * IN.l_kvo)^2 / (2 * OUT.g.S_kvo);
OUT.g.eta_kvo   = IN.b_b_vo / IN.b_k_vo;
OUT.g.b_A_kvo   = (2/3) * (IN.b_b_vo + IN.b_k_vo - (IN.b_b_vo * IN.b_k_vo) / (IN.b_b_vo + IN.b_k_vo));
OUT.g.chi_05_vo = atan(0.5 * (tan(IN.chi_pk_vo * d2r) + tan(IN.chi_zk_vo * d2r))) * r2d;

OUT.M_kr_prf = 1 - 0.7 * sqrt(IN.c_bar) - 3.2 * IN.c_bar * IN.graf.Cya_pow15;
OUT.M_kr     = OUT.M_kr_prf + IN.graf.dM_kr_lam + IN.graf.dM_kr_chi;

if isempty(IN.M_idx_sub)
    sub_candidates = find(IN.M < OUT.M_kr);
    if ~isempty(sub_candidates)
        isub = sub_candidates(1);
    else
        [~, isub] = min(IN.M);
        warning('Все заданные числа Маха >= M_кр (%.3f). Для Гл. 8 выбран минимальный M = %.2f.', ...
                OUT.M_kr, IN.M(isub));
    end
else
    isub = IN.M_idx_sub;
    if isub < 1 || isub > N_M
        error('Индекс IN.M_idx_sub (%d) вне диапазона 1..%d!', isub, N_M);
    end
end
OUT.isub = isub;

if isempty(IN.x_M_abs_m)
    OUT.g.x_bar_T_eff = IN.x_bar_T;
    OUT.g.x_M_m       = OUT.g.x_pk_CAX + IN.x_bar_T * OUT.g.b_A;
else
    OUT.g.x_M_m       = IN.x_M_abs_m;
    OUT.g.x_bar_T_eff = (IN.x_M_abs_m - OUT.g.x_pk_CAX) / OUT.g.b_A;
end

beta_M           = sqrt(abs(1 - IN.M.^2));
OUT.args.arg_nos = beta_M / OUT.g.lam_nos;
OUT.args.arg_cil = beta_M / OUT.g.lam_cil;
OUT.args.arg_kr  = OUT.g.lam_kkr * beta_M;
OUT.args.arg_go  = OUT.g.lam_kgo * beta_M;
OUT.args.arg_vo  = OUT.g.lam_kvo * beta_M;
OUT.args.Re_f    = OUT.V * IN.L_f / OUT.atm.nu;
OUT.args.Re_kr   = OUT.V * OUT.g.b_A_kkr / OUT.atm.nu;
OUT.args.Re_go   = OUT.V * OUT.g.b_A_kgo / OUT.atm.nu;
OUT.args.Re_vo   = OUT.V * OUT.g.b_A_kvo / OUT.atm.nu;

%% 6. Продольный расчет (главы 2-6)

%  Глава 2: Производная Cya_ст^alpha (ф-лы 2.1, 2.7, 2.18)
OUT.ch2.Cy_nos_cil = IN.graf.Cy_nos_cil_0 * (1 - OUT.g.d_bar_vx^2) + ...
                     IN.graf.Cy_zat * (OUT.g.d_bar_vx^2) + ...
                     (2 / 57.3) * IN.phi_vz * OUT.g.F_bar_vx;
if IN.L_korm > 0 && OUT.g.eta_korm < 1
    OUT.ch2.Cy_korm = -0.2 * (2 / 57.3) * (1 - OUT.g.eta_korm^2) * ones(1, N_M);
else
    OUT.ch2.Cy_korm = zeros(1, N_M);
end
OUT.ch2.Cya_f       = OUT.ch2.Cy_nos_cil + OUT.ch2.Cy_korm;
OUT.ch2.Cya_kkr     = IN.graf.Cya_kkr_dlam * OUT.g.lam_kkr;
OUT.ch2.Cya_kkr_rad = OUT.ch2.Cya_kkr * 57.3;
OUT.ch2.Cya_kgo     = IN.graf.Cya_kgo_dlam * OUT.g.lam_kgo;
OUT.ch2.Cya_kgo_rad = OUT.ch2.Cya_kgo * 57.3;

l_01   = (pi / 4) * OUT.g.l_kw;
l_0    = l_01 + IN.d_f;
x_dist = OUT.g.x_pk_CAX_go - (OUT.g.x_pk_CAX_w + OUT.g.b_A_kkr);

OUT.ch2.Kx     = zeros(1, N_M);
OUT.ch2.eps_a  = zeros(1, N_M);
OUT.ch2.eta_go = zeros(1, N_M);
for k = 1:N_M
    if IN.M(k) < 1
        OUT.ch2.Kx(k) = 0.5 * (1 + sqrt(1 + (l_0 / (2 * x_dist))^2 * (1 - IN.M(k)^2)));
    elseif IN.M(k) > 1
        rad = 1 - (l_0 / (2 * x_dist))^2 * (IN.M(k)^2 - 1);
        if rad > 0
            OUT.ch2.Kx(k) = sqrt(rad);
        else
            OUT.ch2.Kx(k) = 0;
        end
    else
        OUT.ch2.Kx(k) = 1.0;
    end
    OUT.ch2.eps_a(k) = (OUT.ch2.Cya_kkr_rad(k) / (2 * pi * OUT.g.lam_kkr)) * ...
        (OUT.g.l_kw^2 / (l_01 * OUT.g.l_kgo)) * IN.graf.K_a_kr(k) * ...
        OUT.ch2.Kx(k) * IN.graf.S_bar_prime_go(k) * IN.graf.i_downwash(k);
    OUT.ch2.eta_go(k) = 1 - OUT.ch2.eps_a(k);
end

OUT.ch2.w_f        = OUT.ch2.Cya_f * OUT.g.S_bar_f;
OUT.ch2.w_kr       = OUT.ch2.Cya_kkr .* IN.graf.Kaa_kr .* IN.graf.KT_kr * OUT.g.S_bar_kr * IN.eta_kr_long;
OUT.ch2.w_go       = OUT.ch2.Cya_kgo .* IN.graf.Kaa_go .* IN.graf.KT_go * OUT.g.S_bar_go .* OUT.ch2.eta_go;
OUT.ch2.Cya_st     = OUT.ch2.w_f + OUT.ch2.w_kr + OUT.ch2.w_go;
OUT.ch2.Cya_st_rad = OUT.ch2.Cya_st * 57.3;

%  Глава 3: Момент тангажа mz_ст^alpha и фокус x_bar_F (ф-лы 3.2–3.5)
if strcmp(IN.nose_vol_mode, '2stage')
    S_step = pi * IN.d_nos_step^2 / 4;
    W_nos  = (1/3) * S_step * IN.L_nos1 + ...
             (1/3) * IN.L_nos2 * (S_step + sqrt(S_step * OUT.g.S_f) + OUT.g.S_f);
else
    W_nos  = (1/3) * OUT.g.S_f * OUT.g.L_nos;
end
OUT.ch3.W_nos  = W_nos;
OUT.ch3.xF_nos = OUT.g.L_nos - W_nos / OUT.g.S_f + IN.graf.dxF_dLnos * OUT.g.L_nos;

if IN.L_korm > 0 && OUT.g.eta_korm < 1
    OUT.ch3.xF_korm = IN.L_f - 0.5 * IN.L_korm;
    OUT.ch3.xF_f    = (OUT.ch2.Cy_nos_cil .* OUT.ch3.xF_nos + ...
                       OUT.ch2.Cy_korm .* OUT.ch3.xF_korm) ./ OUT.ch2.Cya_f;
else
    OUT.ch3.xF_korm = 0.0;
    OUT.ch3.xF_f    = OUT.ch3.xF_nos;
end

OUT.ch3.xF_kr     = OUT.g.x_pk_CAX_w + IN.graf.x_bar_F_kkr * OUT.g.b_A_kkr;
OUT.ch3.xF_go     = OUT.g.x_pk_CAX_go + IN.graf.x_bar_F_kgo * OUT.g.b_A_kgo;
OUT.ch3.xp_f      = OUT.g.x_pk_CAX - OUT.ch3.xF_f;
OUT.ch3.xp_kr     = OUT.g.x_pk_CAX - OUT.ch3.xF_kr;
OUT.ch3.xp_go     = OUT.g.x_pk_CAX - OUT.ch3.xF_go;
OUT.ch3.mz_st     = (OUT.ch2.w_f .* OUT.ch3.xp_f + OUT.ch2.w_kr .* OUT.ch3.xp_kr + ...
                     OUT.ch2.w_go .* OUT.ch3.xp_go) / OUT.g.b_A;
OUT.ch3.mz_st_rad = OUT.ch3.mz_st * 57.3;
OUT.ch3.x_bar_F   = -OUT.ch3.mz_st ./ OUT.ch2.Cya_st;
OUT.ch3.x_F_m     = OUT.ch3.x_bar_F * OUT.g.b_A;

%  Глава 4: Сопротивление Cxa0_ст, отвал поляры A и K_max (ф-лы 4.2–4.22)
F_f               = pi * IN.d_f * OUT.g.L_cil + 0.65 * pi * IN.d_f * OUT.g.L_nos;
OUT.ch4.Cxa0_f_tr = IN.graf.twoCf_f .* IN.graf.eta_M * IN.graf.eta_lam_f * (F_f / (2 * OUT.g.S_f));
OUT.ch4.Cxa_nos   = IN.graf.lam2_Cx_nos / (OUT.g.lam_nos^2);

OUT.ch4.Cp_don = zeros(1, N_M);
for k = 1:N_M
    if IN.M(k) < 0.8 && strcmp(IN.cp_don_sub_mode, 'formula')
        Cf_f = IN.graf.twoCf_f(k) / 2;
        OUT.ch4.Cp_don(k) = -0.055 / sqrt(OUT.g.lam_f * Cf_f);
    else
        OUT.ch4.Cp_don(k) = -IN.graf.Cp_don_fig412(k);
    end
end
OUT.ch4.Cx_don = -OUT.ch4.Cp_don .* IN.graf.K_eta_don * (1 - IN.d_sopl_rel^2);
OUT.ch4.Cxa0_f = OUT.ch4.Cxa0_f_tr + OUT.ch4.Cxa_nos + OUT.ch4.Cx_don;

OUT.ch4.Cxa_p_kr  = 0.925 * IN.graf.twoCf_kr .* IN.graf.eta_M * IN.graf.eta_c;
OUT.ch4.Cxa_p_go  = 0.925 * IN.graf.twoCf_go .* IN.graf.eta_M * IN.graf.eta_c;
OUT.ch4.Cxa_p_vo  = 0.925 * IN.graf.twoCf_vo .* IN.graf.eta_M * IN.graf.eta_c;
OUT.ch4.Cxa_vl_kr = IN.graf.Cxa_vl_romb_kr .* (1 + IN.graf.phi_vl_kr * (IN.graf.K_prof_vl - 1));
OUT.ch4.Cxa_vl_go = IN.graf.Cxa_vl_romb_go .* (1 + IN.graf.phi_vl_go * (IN.graf.K_prof_vl - 1));
OUT.ch4.Cxa_vl_vo = IN.graf.Cxa_vl_romb_vo .* (1 + IN.graf.phi_vl_vo * (IN.graf.K_prof_vl - 1));

S_pf_kr_rel = OUT.g.S_pf    / OUT.g.S;
S_pf_go_rel = OUT.g.S_pf_go / OUT.g.S;
S_pf_vo_rel = OUT.g.S_pf_vo / OUT.g.S;

OUT.ch4.Cxa0_kr = OUT.ch4.Cxa_p_kr + OUT.ch4.Cxa_vl_kr + IN.graf.K_int_mid * OUT.ch4.Cxa_p_kr * S_pf_kr_rel;
OUT.ch4.Cxa0_go = OUT.ch4.Cxa_p_go + OUT.ch4.Cxa_vl_go + IN.graf.K_int_mid * OUT.ch4.Cxa_p_go * S_pf_go_rel;
OUT.ch4.Cxa0_vo = OUT.ch4.Cxa_p_vo + OUT.ch4.Cxa_vl_vo + (0.5 * IN.graf.K_int_mid) * OUT.ch4.Cxa_p_vo * S_pf_vo_rel;

OUT.ch4.Cxa0_st = IN.graf.K_drag_corr * ( ...
    OUT.ch4.Cxa0_f  * OUT.g.S_bar_f + ...
    OUT.ch4.Cxa0_kr .* IN.graf.KT_kr * OUT.g.S_bar_kr + ...
    OUT.ch4.Cxa0_go .* IN.graf.KT_go * OUT.g.S_bar_go + ...
    OUT.ch4.Cxa0_vo .* IN.graf.KT_vo * OUT.g.S_bar_vo ) + IN.graf.dCxa0_tech;

if strcmp(IN.eta_mode_A, 'full')
    eta_A = OUT.g.eta_full;
else
    eta_A = OUT.g.eta_base;
end
OUT.ch4.eta_A   = eta_A;
OUT.ch4.delta_1 = 0.02 * (OUT.g.lam / cos(IN.chi_pk_w * d2r)) * ...
                  (3.1 - 14 / eta_A + IN.delta1_sign20 * (20 / eta_A^2) - 8 / eta_A^3);

OUT.ch4.A = zeros(1, N_M);
for k = 1:N_M
    if IN.M(k) < 1.2
        delta_2 = max(0, OUT.g.lam * (IN.c_bar^(1/3)) * (IN.M(k) - OUT.M_kr));
        lam_ef  = (OUT.g.lam / ((1 + OUT.ch4.delta_1) * (1 + delta_2))) / (1 + S_pf_kr_rel);
        OUT.ch4.A(k) = 1 / (pi * lam_ef);
    else
        OUT.ch4.A(k) = 1 / OUT.ch2.Cya_st_rad(k) - IN.graf.xi_CF_bar(k);
    end
end
OUT.ch4.K_max = 1 ./ (2 * sqrt(OUT.ch4.A .* OUT.ch4.Cxa0_st));

%  Глава 5: Поляры первого рода
OUT.ch5.Cya  = zeros(N_M, length(IN.alphas));
OUT.ch5.Cxai = zeros(N_M, length(IN.alphas));
OUT.ch5.Cxa  = zeros(N_M, length(IN.alphas));
for k = 1:N_M
    OUT.ch5.Cya(k,:)  = OUT.ch2.Cya_st(k) * IN.alphas;
    OUT.ch5.Cxai(k,:) = OUT.ch4.A(k) * OUT.ch5.Cya(k,:).^2;
    OUT.ch5.Cxa(k,:)  = OUT.ch4.Cxa0_st(k) + OUT.ch5.Cxai(k,:);
end

%  Глава 6: Балансировочная поляра
OUT.ch6.phi_go_par = IN.k_phi_par * IN.phi_st_perp;
x_bar_Fgo = abs(OUT.ch3.xp_go) / OUT.g.b_A;
C_tilde   = OUT.ch2.Cya_kgo .* IN.graf.Kphi_dKphi_go .* IN.graf.KT_go .* OUT.ch2.eta_go * OUT.g.S_bar_go;
OUT.ch6.par  = calc_trim(OUT.ch2.Cya_st, OUT.ch3.x_bar_F, OUT.ch4.Cxa0_st, OUT.ch4.A, ...
                         C_tilde, OUT.ch2.Cya_kgo_rad, x_bar_Fgo, OUT.g.x_bar_T_eff, OUT.ch6.phi_go_par);
OUT.ch6.perp = calc_trim(OUT.ch2.Cya_st, OUT.ch3.x_bar_F, OUT.ch4.Cxa0_st, OUT.ch4.A, ...
                         C_tilde, OUT.ch2.Cya_kgo_rad, x_bar_Fgo, OUT.g.x_bar_T_eff, IN.phi_st_perp);

%% 7. Боковое движение (глава 7)
OUT.ch7.x_M     = OUT.g.x_M_m;
x_bar_f         = OUT.ch7.x_M / IN.L_f;
k_beta          = 0.32 * (x_bar_f - 0.25) + 1.5 / (OUT.g.lam_f^1.5);
OUT.ch7.my_f    = (k_beta * IN.d_f * IN.L_f^2) / (OUT.g.S * IN.l_w);

Cz_f = -(OUT.ch2.Cya_f * 57.3) * OUT.g.S_bar_f;
OUT.ch7.Kbeta_dKbeta = 0.5 * IN.graf.Kaa_vo_fig211;
if strcmp(IN.vo_half_mode, 'strict_p92')
    Cz_vo_iz = -0.5 * IN.graf.Cya_vo_rad;
else
    Cz_vo_iz = -IN.graf.Cya_vo_rad;
end
Cz_vo         = Cz_vo_iz .* IN.graf.KT_vo .* OUT.ch7.Kbeta_dKbeta * OUT.g.S_bar_vo;
OUT.ch7.Cz_vo = Cz_vo;
OUT.ch7.Cz_st = Cz_f + Cz_vo;

y_A_vo          = ((IN.b_b_vo + 2 * IN.b_k_vo) / (IN.b_b_vo + IN.b_k_vo)) * (IN.l_kvo / 3);
y_vo            = IN.d_f / 2 + y_A_vo;
x_pk_CAX_vo     = (IN.L_f - IN.b_b_vo) + y_A_vo * tan(IN.chi_pk_vo * d2r);
OUT.ch7.L_vo    = (x_pk_CAX_vo + IN.graf.x_bar_F_vo * OUT.g.b_A_kvo) - OUT.ch7.x_M;
OUT.ch7.my_vo   = Cz_vo .* (OUT.ch7.L_vo / IN.l_w);
OUT.ch7.my_st   = OUT.ch7.my_f + OUT.ch7.my_vo;
if any(OUT.ch7.my_st > 0)
    warning('В Гл. 7 получено my_ст^beta > 0 (путевая неустойчивость). Проверьте IN.vo_half_mode и x_M!');
end

z_kr            = OUT.g.z_A_kkr;
z_bar_kr        = z_kr / (IN.l_w / 2);
OUT.ch7.mx_psi  = -0.5 * OUT.ch2.Cya_kkr_rad .* IN.graf.KT_kr * IN.eta_kr_ch7 .* IN.graf.Kaa_kr * ...
                  z_bar_kr * (IN.psi_kr * d2r) * (cos(IN.chi_pk_w * d2r)^2) * OUT.g.S_bar_kr;
OUT.ch7.mx_vo   = Cz_vo * (y_vo / IN.l_w);
OUT.ch7.mx_i    = (IN.graf.k_i_kr * IN.d_f^2 * IN.b_0_full + ...
                   IN.graf.k_i_go * IN.d_f^2 * IN.b_0_go) / (OUT.g.S * IN.l_w);
OUT.ch7.mx_st   = OUT.ch7.mx_psi + OUT.ch7.mx_vo + OUT.ch7.mx_i;

if any(abs(OUT.ch7.Cz_st) < 1e-9)
    error('Cz_ст^beta равно нулю — проверьте исходные данные ВО и фюзеляжа!');
end
OUT.ch7.x_bar_Fb = -(OUT.ch7.my_st ./ OUT.ch7.Cz_st) * (IN.l_w / OUT.g.b_A);
OUT.ch7.y_bar_Fb = -(OUT.ch7.mx_st ./ OUT.ch7.Cz_st) * (IN.l_w / OUT.g.b_A);

%% [8] РАЗДЕЛ III. УЧЕТ НЕСИММЕТРИИ И СХЕМЫ «ВЫСОКОПЛАН» (ГЛАВА 8)
OUT.ch8.Kaa_hw     = sqrt(IN.graf.Kaa_kr(isub) / OUT.g.S_bar_kr);
OUT.ch8.Cya_st_hw  = OUT.ch2.w_f(isub) + ...
                     OUT.ch2.Cya_kkr(isub) * OUT.ch8.Kaa_hw * IN.graf.KT_kr(isub) * ...
                     OUT.g.S_bar_kr * IN.eta_kr_long + OUT.ch2.w_go(isub);

OUT.ch8.Cxa0_kr_hw = OUT.ch4.Cxa_p_kr(isub) + OUT.ch4.Cxa_vl_kr(isub) + ...
                     IN.graf.K_int_hw * OUT.ch4.Cxa_p_kr(isub) * S_pf_kr_rel;
OUT.ch8.Cxa0_asym  = IN.graf.K_drag_corr * ( ...
                     OUT.ch4.Cxa0_f(isub)  * OUT.g.S_bar_f + ...
                     OUT.ch8.Cxa0_kr_hw    * IN.graf.KT_kr(isub) * OUT.g.S_bar_kr + ...
                     OUT.ch4.Cxa0_go(isub) * IN.graf.KT_go(isub) * OUT.g.S_bar_go + ...
                     OUT.ch4.Cxa0_vo(isub) * IN.graf.KT_vo(isub) * OUT.g.S_bar_vo ) + IN.graf.dCxa0_tech;

if abs(IN.f_bar) < 1e-6
    OUT.ch8.Cya_kkr_star = 0.0;
else
    Cxa0_kr_iso = OUT.ch4.Cxa_p_kr(isub) + OUT.ch4.Cxa_vl_kr(isub);
    dCxa_prof   = max(0, Cxa0_kr_iso - IN.graf.Cxa_min_fig83);
    OUT.ch8.Cya_kkr_star = sqrt(dCxa_prof * OUT.ch2.Cya_kkr_rad(isub));
end
OUT.ch8.a0_kr_star = IN.graf.da0_dCya_star * OUT.ch8.Cya_kkr_star;
OUT.ch8.a0_kr      = (OUT.ch8.a0_kr_star - IN.phi_kr) * (IN.graf.Kphi_dKphi_kr / OUT.ch8.Kaa_hw);
OUT.ch8.a0_st      = (OUT.ch2.Cya_kkr(isub) * OUT.ch8.Kaa_hw * OUT.ch8.a0_kr * ...
                      IN.graf.KT_kr(isub) * OUT.g.S_bar_kr + ...
                      OUT.ch2.Cya_kgo(isub) * IN.graf.Kaa_go(isub) * IN.graf.KT_go(isub) * ...
                      OUT.g.S_bar_go * (OUT.ch2.eps_a(isub) * OUT.ch8.a0_kr)) / OUT.ch8.Cya_st_hw;
OUT.ch8.Cya_star   = -OUT.ch8.Cya_st_hw * OUT.ch8.a0_st;
OUT.ch8.Kmax_asym  = 1 / (2 * (sqrt(OUT.ch4.A(isub) * OUT.ch8.Cxa0_asym) - ...
                               OUT.ch4.A(isub) * OUT.ch8.Cya_star));

%% 9. Вывод данных для отчета (tables_for_word.txt)
if ~exist('output_results', 'dir'), mkdir('output_results'); end
fid = fopen('output_results/tables_for_word.txt', 'w');
if fid == -1
    error('Не удалось открыть output_results/tables_for_word.txt');
end

print_both(fid, '=== РАСЧЕТ МиГ-23МЛ | H = %d м | M = [%s] ===\n', ...
    IN.H, strtrim(fmt_vec(IN.M, 2)));

print_both(fid, '\n--- Таблица 1.2 (Атмосфера и скорости) ---\n');
print_both(fid, '  [T]   = %.3f К\n', OUT.atm.T);
print_both(fid, '  [p]   = %.5e Па\n', OUT.atm.p);
print_both(fid, '  [rho] = %.6f кг/м^3\n', OUT.atm.rho);
print_both(fid, '  [nu]  = %.4e м^2/с\n', OUT.atm.nu);
print_both(fid, '  [a]   = %.3f м/с\n', OUT.atm.a);
for k = 1:N_M
    print_both(fid, '  [V%d]  = %.2f м/с\n', k, OUT.V(k));
end

print_both(fid, '\n--- Таблица 2.1 (Подъемная сила) ---\n');
for k = 1:N_M
    print_both(fid, '  M%d = %.2f:\n', k, IN.M(k));
    print_both(fid, '    [arg_nos%d] = %.3f | [arg_cil%d] = %.3f\n', k, OUT.args.arg_nos(k), k, OUT.args.arg_cil(k));
    print_both(fid, '    [arg_kr%d]  = %.2f  | [arg_go%d]  = %.2f\n', k, OUT.args.arg_kr(k), k, OUT.args.arg_go(k));
    print_both(fid, '    [Cy_nc%d]   = %.4f | [Cy_z%d]    = %.4f\n', k, IN.graf.Cy_nos_cil_0(k), k, IN.graf.Cy_zat(k));
    print_both(fid, '    [Cya_f%d]   = %.4f\n', k, OUT.ch2.Cya_f(k));
    print_both(fid, '    [Cya_kr_dl%d] = %.4f | [Cya_kr%d] = %.4f\n', k, IN.graf.Cya_kkr_dlam(k), k, OUT.ch2.Cya_kkr(k));
    print_both(fid, '    [Cya_go_dl%d] = %.4f | [Cya_go%d] = %.4f\n', k, IN.graf.Cya_kgo_dlam(k), k, OUT.ch2.Cya_kgo(k));
    print_both(fid, '    [Kaa_kr%d]  = %.3f  | [Kaa_go%d]  = %.3f\n', k, IN.graf.Kaa_kr(k), k, IN.graf.Kaa_go(k));
    print_both(fid, '    [KT_kr%d]   = %.3f  | [KT_go%d]   = %.3f\n', k, IN.graf.KT_kr(k), k, IN.graf.KT_go(k));
    print_both(fid, '    [eps%d]     = %.3f  | [eta_go%d]  = %.3f\n', k, OUT.ch2.eps_a(k), k, OUT.ch2.eta_go(k));
    print_both(fid, '    [Cya_st%d]  = %.4f | [Cya_st_rad%d] = %.2f\n', k, OUT.ch2.Cya_st(k), k, OUT.ch2.Cya_st_rad(k));
end

print_both(fid, '\n--- Таблица 3.1 (Момент тангажа и фокус) ---\n');
for k = 1:N_M
    print_both(fid, '  M%d = %.2f:\n', k, IN.M(k));
    print_both(fid, '    [dxF_nos%d] = %.3f | [xF_f%d] = %.3f\n', k, IN.graf.dxF_dLnos(k), k, OUT.ch3.xF_f(k));
    print_both(fid, '    [xbF_kr%d]  = %.3f | [xF_kr%d] = %.3f\n', k, IN.graf.x_bar_F_kkr(k), k, OUT.ch3.xF_kr(k));
    print_both(fid, '    [xbF_go%d]  = %.3f | [xF_go%d] = %.3f\n', k, IN.graf.x_bar_F_kgo(k), k, OUT.ch3.xF_go(k));
    print_both(fid, '    [xpf%d] = %.3f | [xpkr%d] = %.3f | [xpgo%d] = %.3f\n', ...
        k, OUT.ch3.xp_f(k), k, OUT.ch3.xp_kr(k), k, OUT.ch3.xp_go(k));
    print_both(fid, '    [mz_st%d] = %.4f | [x_bar_F%d] = %.3f | [x_F_m%d] = %.3f\n', ...
        k, OUT.ch3.mz_st(k), k, OUT.ch3.x_bar_F(k), k, OUT.ch3.x_F_m(k));
end

print_both(fid, '\n--- Таблица 4.1 (Сопротивление, отвал поляры, качество) ---\n');
for k = 1:N_M
    print_both(fid, '  M%d = %.2f:\n', k, IN.M(k));
    print_both(fid, '    [Ref%d] = %.2f | [Rekr%d] = %.2f\n', k, OUT.args.Re_f(k)/1e8, k, OUT.args.Re_kr(k)/1e7);
    print_both(fid, '    [2Cff%d] = %.5f | [etaM%d] = %.3f\n', k, IN.graf.twoCf_f(k), k, IN.graf.eta_M(k));
    print_both(fid, '    [Cxftr%d] = %.4f | [Cxnos%d] = %.4f | [Cxdon%d] = %.4f\n', ...
        k, OUT.ch4.Cxa0_f_tr(k), k, OUT.ch4.Cxa_nos(k), k, OUT.ch4.Cx_don(k));
    print_both(fid, '    [Cxa0_f%d] = %.4f\n', k, OUT.ch4.Cxa0_f(k));
    print_both(fid, '    [Cxkr%d] = %.4f | [Cxgo%d] = %.4f | [Cxvo%d] = %.4f\n', ...
        k, OUT.ch4.Cxa0_kr(k), k, OUT.ch4.Cxa0_go(k), k, OUT.ch4.Cxa0_vo(k));
    print_both(fid, '    [Cxa0_st%d] = %.4f | [A%d] = %.4f | [Kmax%d] = %.2f\n', ...
        k, OUT.ch4.Cxa0_st(k), k, OUT.ch4.A(k), k, OUT.ch4.K_max(k));
end

print_both(fid, '\n--- Таблица 5.1 (Поляры первого рода) ---\n');
for k = 1:N_M
    print_both(fid, '  M%d = %.2f:\n', k, IN.M(k));
    for j = 1:length(IN.alphas)
        al = round(IN.alphas(j));
        if al > 0
            print_both(fid, '    [Cy%d_%d] = %.4f | [Cx%d_%d] = %.4f\n', ...
                k, al, OUT.ch5.Cya(k,j), k, al, OUT.ch5.Cxa(k,j));
        else
            print_both(fid, '    [Cx%d_%d] = %.4f\n', k, al, OUT.ch5.Cxa(k,j));
        end
    end
end

print_both(fid, '\n--- Таблица 6.1 (Балансировка, phi_го|| = %.2f°) ---\n', OUT.ch6.phi_go_par);
for k = 1:N_M
    print_both(fid, '  M%d = %.2f:\n', k, IN.M(k));
    print_both(fid, '    [marg%d] = %.3f | [mzaT%d] = %.4f\n', k, OUT.ch6.par.margin(k), k, OUT.ch6.par.mz_a(k));
    print_both(fid, '    [dCygo%d] = %.4f | [dmzgo%d] = %.4f\n', k, OUT.ch6.par.dCya_go(k), k, OUT.ch6.par.dmz_go(k));
    print_both(fid, '    [abal%d] = %.2f | [Cyabala%d] = %.4f\n', k, OUT.ch6.par.a_bal(k), k, OUT.ch6.par.Cya_bal_a(k));
    print_both(fid, '    [Cyabal%d] = %.4f | [Cxabal%d] = %.4f | [Abal%d] = %.4f\n', ...
        k, OUT.ch6.par.Cya_bal(k), k, OUT.ch6.par.Cxa_bal(k), k, OUT.ch6.par.A_bal(k));
end
print_both(fid, '  Для Таблицы 8.2: [Cya_bal_a1] = %.4f\n', OUT.ch6.par.Cya_bal_a(1));

print_both(fid, '\n--- Таблица 7.1 (Боковое движение, 1/рад) ---\n');
print_both(fid, '  [x_M] = %.3f м | [mxi] = %.4f | [myf] = %.4f\n', OUT.ch7.x_M, OUT.ch7.mx_i, OUT.ch7.my_f);
for k = 1:N_M
    print_both(fid, '  M%d = %.2f:\n', k, IN.M(k));
    print_both(fid, '    [Cyavo%d] = %.3f | [Kb%d] = %.3f | [Cz_st%d] = %.3f\n', ...
        k, IN.graf.Cya_vo_rad(k), k, OUT.ch7.Kbeta_dKbeta(k), k, OUT.ch7.Cz_st(k));
    print_both(fid, '    [mxp%d] = %.4f | [mxv%d] = %.4f | [mx_st%d] = %.4f\n', ...
        k, OUT.ch7.mx_psi(k), k, OUT.ch7.mx_vo(k), k, OUT.ch7.mx_st(k));
    print_both(fid, '    [myv%d] = %.4f | [my_st%d] = %.4f\n', k, OUT.ch7.my_vo(k), k, OUT.ch7.my_st(k));
    print_both(fid, '    [xFb%d] = %.3f | [yFb%d] = %.3f\n', k, OUT.ch7.x_bar_Fb(k), k, OUT.ch7.y_bar_Fb(k));
end

print_both(fid, '\n--- Таблица 8.1 (Несимметрия и высокоплан, M = %.2f) ---\n', IN.M(isub));
print_both(fid, '  [Kaa_hw]    = %.3f\n', OUT.ch8.Kaa_hw);
print_both(fid, '  [Cya_st_hw] = %.4f\n', OUT.ch8.Cya_st_hw);
print_both(fid, '  [Cxa0_asym] = %.4f\n', OUT.ch8.Cxa0_asym);
print_both(fid, '  [Cxamin]    = %.5f | [Cya_kkr_s] = %.4f\n', IN.graf.Cxa_min_fig83, OUT.ch8.Cya_kkr_star);
print_both(fid, '  [a0_kr]     = %.3f | [a0_st] = %.3f\n', OUT.ch8.a0_kr, OUT.ch8.a0_st);
print_both(fid, '  [Cya_star]  = %.4f | [Kmax_asym] = %.2f\n', OUT.ch8.Cya_star, OUT.ch8.Kmax_asym);

fclose(fid);
fprintf('\nГотово: output_results/tables_for_word.txt\n');

%% 10. Графики
c_navy = [0.11 0.21 0.36]; c_blue = [0.15 0.39 0.92]; c_teal = [0.06 0.46 0.43];
c_red  = [0.73 0.11 0.11]; c_amb  = [0.71 0.33 0.04]; c_purp = [0.43 0.16 0.85];
palette = {c_navy, c_red, c_teal, c_blue, c_purp};

%  РИС. 1: Зависимости характеристик от числа Маха M_inf
f1 = figure('Color', 'w', 'Position', [40 40 1040 860]);
M_all = [IN.M, IN.GROUP.M];
M_lo  = max(0.2, floor(min(M_all) * 5) / 5 - 0.2);
M_hi  = ceil(max(M_all) * 5) / 5 + 0.2;
M_xticks = M_lo:0.2:M_hi;

plot_mach_sub(1, IN.M, OUT.ch4.Cxa0_st, IN.GROUP.M, IN.GROUP.Cxa0,  OUT.M_kr, c_navy, c_amb, M_xticks, 'а) C_{xa0 ст}(M_\infty)', 'C_{xa0 ст}', 0.01);
plot_mach_sub(2, IN.M, OUT.ch2.Cya_st,  IN.GROUP.M, IN.GROUP.Cya_a, OUT.M_kr, c_blue, c_amb, M_xticks, 'б) C_{ya ст}^\alpha(M_\infty)', 'C_{ya ст}^\alpha, 1/град', 0.02);
plot_mach_sub(3, IN.M, OUT.ch4.K_max,   IN.GROUP.M, IN.GROUP.Kmax,  OUT.M_kr, c_teal, c_amb, M_xticks, 'в) K_{max}(M_\infty)', 'K_{max}', 2);
plot_mach_sub(4, IN.M, OUT.ch4.A,       IN.GROUP.M, IN.GROUP.A,     OUT.M_kr, c_red,  c_amb, M_xticks, 'г) Отвал поляры A(M_\infty)', 'A', 0.05);
plot_mach_sub(5, IN.M, OUT.ch3.x_bar_F, IN.GROUP.M, IN.GROUP.xF,    OUT.M_kr, c_purp, c_amb, M_xticks, 'д) Фокус x_{F\alpha ст}(M_\infty)', 'x_{F\alpha ст}', 0.2);

subplot(3, 2, 6); axis off;

print(f1, 'output_results/fig1_mach.png', '-dpng', '-r300');

%  РИС. 2: Поляры первого рода (Глава 5)
f2 = figure('Color', 'w', 'Position', [80 80 820 560]); hold on; grid on;
a_c = linspace(0, max(IN.alphas) + 0.5, 100);
cx_max_all = 0; cy_max_all = 0;
for k = 1:N_M
    col  = palette{mod(k - 1, length(palette)) + 1};
    cy_c = OUT.ch2.Cya_st(k) * a_c;
    cx_c = OUT.ch4.Cxa0_st(k) + OUT.ch4.A(k) * cy_c.^2;
    cx_max_all = max(cx_max_all, max(cx_c));
    cy_max_all = max(cy_max_all, max(cy_c));
    plot(cx_c, cy_c, 'Color', col, 'LineWidth', 2.0, ...
         'DisplayName', sprintf('M = %.2f (K_{max} = %.2f)', IN.M(k), OUT.ch4.K_max(k)));
    plot(OUT.ch5.Cxa(k,:), OUT.ch5.Cya(k,:), 'o', 'MarkerFaceColor', col, ...
         'MarkerEdgeColor', 'w', 'HandleVisibility', 'off');
    cy_opt = sqrt(OUT.ch4.Cxa0_st(k) / OUT.ch4.A(k));
    cx_opt = 2 * OUT.ch4.Cxa0_st(k);
    plot([0, cx_opt * 1.3], [0, cy_opt * 1.3], ':', 'Color', col, 'LineWidth', 1.1, 'HandleVisibility', 'off');
    plot(cx_opt, cy_opt, 'd', 'MarkerFaceColor', c_teal, 'MarkerEdgeColor', c_teal, 'HandleVisibility', 'off');
    for j = 1:length(IN.alphas)
        text(OUT.ch5.Cxa(k,j) + 0.003, OUT.ch5.Cya(k,j) + 0.025, ...
             sprintf('%g°', IN.alphas(j)), 'Color', col, 'FontWeight', 'bold');
    end
end
dx2 = 0.02; if cx_max_all > 0.24, dx2 = 0.05; end
xhi2 = ceil(cx_max_all / dx2) * dx2 + dx2;
yhi2 = ceil(cy_max_all / 0.2) * 0.2 + 0.2;
set(gca, 'XTick', 0:dx2:xhi2, 'YTick', 0:0.2:yhi2);
xlim([0 xhi2]); ylim([-0.02 yhi2]);
xlabel('C_{xa ст}'); ylabel('C_{ya ст}');
title('Поляры первого рода симметричного самолета C_{xa ст} = f(C_{ya ст})');
legend('Location', 'southeast');
print(f2, 'output_results/fig2_polars.png', '-dpng', '-r300');

%  РИС. 3: Определение балансировочных углов атаки mz(alpha) (Глава 6)
f3 = figure('Color', 'w', 'Position', [100 100 max(520, 480 * N_M) 430]);
for k = 1:N_M
    subplot(1, N_M, k); hold on; grid on;
    col = palette{mod(k - 1, length(palette)) + 1};
    mza = OUT.ch6.par.mz_a(k);
    dmz = OUT.ch6.par.dmz_go(k);
    ab  = OUT.ch6.par.a_bal(k);
    alim = max(4, ceil(abs(ab) * 1.5));
    a_lin = linspace(-alim, alim, 80);
    ymax3 = max(0.2, ceil((abs(mza) * alim + abs(dmz)) * 10) / 10);
    dy3 = 0.1; if ymax3 > 0.6, dy3 = 0.2; end
    plot([-alim alim], [0 0], 'k-', 'HandleVisibility', 'off');
    plot([0 0], [-ymax3 ymax3], 'k-', 'HandleVisibility', 'off');
    plot(a_lin, mza * a_lin, 'Color', col, 'LineWidth', 2.0, 'DisplayName', '\phi_{го}=0°');
    plot(a_lin, mza * a_lin + dmz, '--', 'Color', c_teal, 'LineWidth', 1.8, ...
         'DisplayName', sprintf('\\phi_{го||}=%.1f°', OUT.ch6.phi_go_par));
    plot(a_lin, mza * a_lin - dmz, '-.', 'Color', c_amb,  'LineWidth', 1.8, ...
         'DisplayName', sprintf('\\phi_{го||}=%+.1f°', -OUT.ch6.phi_go_par));
    plot([ab, -ab], [0, 0], 'ko', 'MarkerFaceColor', 'k', 'HandleVisibility', 'off');
    text(ab, 0.08 * ymax3, sprintf('\\alpha_{бал}=%+.2f°', ab), ...
         'HorizontalAlignment', 'center', 'FontWeight', 'bold');
    set(gca, 'XTick', -alim:max(1, ceil(alim/4)):alim, 'YTick', -ymax3:dy3:ymax3);
    xlim([-alim alim]); ylim([-ymax3 ymax3]);
    title(sprintf('M = %.2f (x_T = %.2f)', IN.M(k), OUT.g.x_bar_T_eff));
    xlabel('\alpha, град'); ylabel('m_{z ст}');
    legend('Location', 'northeast');
end
print(f3, 'output_results/fig3_mz_trim.png', '-dpng', '-r300');

%  РИС. 4: Балансировочные поляры (Глава 6)
f4 = figure('Color', 'w', 'Position', [120 120 max(520, 480 * N_M) 450]);
for k = 1:N_M
    subplot(1, N_M, k); hold on; grid on;
    C0   = OUT.ch4.Cxa0_st(k);
    Ao   = OUT.ch4.A(k);
    Ab   = OUT.ch6.par.A_bal(k);
    dCya = abs(OUT.ch6.par.dCya_go(k));
    dCxa = OUT.ch6.par.dCxa_go(k);
    cyA  = OUT.ch6.par.Cya_bal(k);
    cxA  = OUT.ch6.par.Cxa_bal(k);
    cylim = max(0.20, ceil(abs(cyA) * 2.2 * 10) / 10);
    cy    = linspace(-cylim, cylim, 140);
    cyb   = linspace(-abs(cyA) * 1.3, abs(cyA) * 1.3, 120);
    x_bal_max = max([C0 + Ao * cylim^2, C0 + Ab * (abs(cyA) * 1.3)^2]);
    xlo4  = max(0, floor(C0 / 0.01) * 0.01 - 0.005);
    dx4   = 0.005; if (x_bal_max - xlo4) > 0.035, dx4 = 0.01; end
    xhi4  = ceil(x_bal_max / dx4) * dx4 + dx4;
    dy4   = 0.1; if cylim <= 0.25, dy4 = 0.05; end

    plot([xlo4 xhi4], [0 0], '-', 'Color', [0.5 0.5 0.5], 'HandleVisibility', 'off');
    plot(C0 + Ao * cy.^2, cy, 'Color', c_navy, 'LineWidth', 1.8, 'DisplayName', '1 — исходная');
    plot((C0 + dCxa) + Ao * (cy - dCya).^2, cy, ':',  'Color', c_amb,  'LineWidth', 1.2, 'DisplayName', '2 — +\phi_{го||}');
    plot((C0 + dCxa) + Ao * (cy + dCya).^2, cy, '-.', 'Color', c_teal, 'LineWidth', 1.2, 'DisplayName', '3 — -\phi_{го||}');
    plot(C0 + Ab * cyb.^2, cyb, '--', 'Color', c_red, 'LineWidth', 2.2, 'DisplayName', 'Балансировочная');
    plot([C0, cxA, cxA], [0, cyA, -cyA], 'ro', 'MarkerFaceColor', c_red, 'HandleVisibility', 'off');
    set(gca, 'XTick', floor(xlo4/dx4)*dx4:dx4:xhi4, 'YTick', -cylim:dy4:cylim);
    xlim([xlo4 xhi4]); ylim([-cylim cylim]);
    title(sprintf('M = %.2f (A=%.4f; A_{бал}=%.4f)', IN.M(k), Ao, Ab));
    xlabel('C_{xa ст}'); ylabel('C_{ya ст}');
    legend('Location', 'northeast');
end
print(f4, 'output_results/fig4_bal_polars.png', '-dpng', '-r300');

%  РИС. 5: Поляра несимметричного самолета (Глава 8 vs Глава 5)
f5 = figure('Color', 'w', 'Position', [150 150 780 540]); hold on; grid on;
cyp = linspace(-0.2, 1.0, 140);
cx_sym  = OUT.ch4.Cxa0_st(isub) + OUT.ch4.A(isub) * cyp.^2;
cx_asym = OUT.ch8.Cxa0_asym + OUT.ch4.A(isub) * (cyp - OUT.ch8.Cya_star).^2;
xhi5 = ceil(max([max(cx_sym), max(cx_asym)]) / 0.02) * 0.02 + 0.01;
plot([0 xhi5], [0 0], '-', 'Color', [0.5 0.5 0.5], 'HandleVisibility', 'off');
plot(cx_sym,  cyp, '--', 'Color', c_navy, 'LineWidth', 2.0, ...
     'DisplayName', sprintf('Симметричная, среднеплан (K_{max} = %.2f)', OUT.ch4.K_max(isub)));
plot(cx_asym, cyp, '-',  'Color', c_teal, 'LineWidth', 2.3, ...
     'DisplayName', sprintf('Несимметричная, высокоплан (\\alpha_0 = %+.2f°, K_{max}^{нес} = %.2f)', ...
                            OUT.ch8.a0_st, OUT.ch8.Kmax_asym));
plot(OUT.ch8.Cxa0_asym, OUT.ch8.Cya_star, 'ro', 'MarkerFaceColor', c_red, ...
     'DisplayName', sprintf('Минимум C_{xa} (%.4f; %.3f)', OUT.ch8.Cxa0_asym, OUT.ch8.Cya_star));
set(gca, 'XTick', 0:0.02:xhi5, 'YTick', -0.2:0.2:1.0);
xlim([0 xhi5]); ylim([-0.2 1.0]);
xlabel('C_{xa ст}'); ylabel('C_{ya ст}');
title(sprintf('Влияние несимметрии и схемы «высокоплан» на поляру (M = %.2f, Глава 8)', IN.M(isub)));
legend('Location', 'southeast');
print(f5, 'output_results/fig5_asym_polar.png', '-dpng', '-r300');

fprintf('>>> Все 5 графиков сохранены в папку output_results/ (300 DPI).\n');

%% Вспомогательные функции
function [T, p, rho, nu, a] = isa_mai_table(H)
    tbl = [
        0,     288.150, 1.01325e5, 1.22500,   1.4607e-5, 340.294;
        1000,  281.651, 8.98763e4, 1.11166,   1.5813e-5, 336.435;
        2000,  275.154, 7.95014e4, 1.00655,   1.7147e-5, 332.532;
        3000,  268.659, 7.01212e4, 0.909254,  1.8628e-5, 328.584;
        4000,  262.166, 6.16604e4, 0.819347,  2.0275e-5, 324.589;
        5000,  255.676, 5.40483e4, 0.736429,  2.2110e-5, 320.545;
        6000,  249.187, 4.72176e4, 0.660111,  2.4162e-5, 316.452;
        7000,  242.700, 4.11053e4, 0.590018,  2.6461e-5, 312.306;
        8000,  236.215, 3.56516e4, 0.525786,  2.9044e-5, 308.105;
        9000,  229.733, 3.08007e4, 0.467063,  3.1957e-5, 303.848;
        10000, 223.252, 2.64999e4, 0.413510,  3.5251e-5, 299.532;
        11000, 216.740, 2.26999e4, 0.364801,  3.8988e-5, 295.154;
        12000, 216.650, 1.93994e4, 0.311937,  4.5574e-5, 295.069;
        15000, 216.650, 1.21118e4, 0.194755,  7.2995e-5, 295.069;
        18000, 216.650, 7.56521e3, 0.121642,  1.1686e-4, 295.069;
        20000, 216.650, 5.52929e3, 0.0889097, 1.5989e-4, 295.069;
        25000, 221.552, 2.54921e3, 0.0400837, 3.6135e-4, 298.389;
        28000, 224.527, 1.61619e3, 0.0250762, 5.8405e-4, 300.386
    ];
    T   = interp1(tbl(:,1), tbl(:,2), H, 'linear');
    p   = interp1(tbl(:,1), tbl(:,3), H, 'linear');
    rho = interp1(tbl(:,1), tbl(:,4), H, 'linear');
    nu  = interp1(tbl(:,1), tbl(:,5), H, 'linear');
    a   = interp1(tbl(:,1), tbl(:,6), H, 'linear');
end

function R = calc_trim(Cya_a, xF, Cxa0, Ao, Ct, Cht_rad, xFgo, xT, phi)
    R.margin = xF - xT;
    if any(abs(R.margin) < 1e-6)
        error('Нейтральная центровка (x_bar_F == x_bar_T): деление на 0 в Гл. 6!');
    end
    if any(R.margin < 0)
        warning('Самолет продольно неустойчив (x_bar_F < x_bar_T) на одном из режимов!');
    end
    R.mz_a      = -Cya_a .* R.margin;
    R.arm_go    = xFgo - xT;
    R.dCya_go   = Ct * phi;
    R.dmz_go    = -R.dCya_go .* R.arm_go;
    R.a_bal     = -R.dmz_go ./ R.mz_a;
    R.Cya_bal_a = Cya_a .* (1 - R.margin ./ R.arm_go);
    R.Cya_bal   = R.Cya_bal_a .* R.a_bal;
    R.dCxa_go   = (R.dCya_go.^2) ./ Cht_rad;
    R.Cxa_bal   = (Cxa0 + Ao .* (Cya_a .* R.a_bal).^2) + R.dCxa_go;
    R.A_bal     = (R.Cxa_bal - Cxa0) ./ (R.Cya_bal.^2);
end

function plot_mach_sub(idx, M_own, Y_own, M_grp, Y_grp, M_kr, col, col_kr, xticks_v, ttl, ylb, dy)
    subplot(3, 2, idx); hold on; grid on;
    M_all = [M_own, M_grp];
    Y_all = [Y_own, Y_grp];
    [Ms, ord] = unique(M_all);
    Ys = Y_all(ord);
    if length(Ms) >= 3
        mg = linspace(min(Ms), max(Ms), 120);
        plot(mg, pchip(Ms, Ys, mg), '-', 'Color', col, 'LineWidth', 1.6);
    elseif length(Ms) == 2
        plot(Ms, Ys, '--', 'Color', col, 'LineWidth', 1.4);
    end
    plot(M_own, Y_own, 'o', 'MarkerFaceColor', col, 'MarkerEdgeColor', 'w', 'MarkerSize', 7);
    if ~isempty(M_grp)
        plot(M_grp, Y_grp, 's', 'MarkerFaceColor', 'w', 'MarkerEdgeColor', col, 'MarkerSize', 6, 'LineWidth', 1.2);
    end
    ylo = floor(min(Ys) / dy) * dy - dy;
    yhi = ceil(max(Ys) / dy) * dy + dy;
    if ylo < 0 && min(Ys) >= 0, ylo = 0; end
    plot([M_kr M_kr], [ylo yhi], ':', 'Color', col_kr, 'LineWidth', 1.3);
    set(gca, 'XTick', xticks_v, 'YTick', ylo:dy:yhi);
    xlim([xticks_v(1) xticks_v(end)]); ylim([ylo yhi]);
    title(ttl); xlabel('M_\infty'); ylabel(ylb);
end

function print_both(fid, varargin)
    fprintf(varargin{:});
    fprintf(fid, varargin{:});
end

function s = fmt_vec(v, prec)
    parts = cell(1, length(v));
    spec  = sprintf('%%11.%df', prec);
    for k = 1:length(v)
        parts{k} = strrep(sprintf(spec, v(k)), '.', ',');
    end
    s = strjoin(parts, ' | ');
end