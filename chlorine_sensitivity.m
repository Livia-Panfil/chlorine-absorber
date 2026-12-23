% Chlorine absorber sensitivity calculation
% The input profiles come from the Excel design calculation described in report.pdf.
% The same balance profile is used for all 13 cases.

%% Input numbers from Excel
nI = 52.1713611111111;            % carrier gas flow, mol/s
D0 = 1.27511475706822;            % design diameter, m
Akin = 100936000477723;           % Arrhenius prefactor
Ea = 46646.2019081352;            % activation energy, J/mol
R = 8.314462618;
P = 101325;                       % Pa
Yin = 0.1877250875;
Yout = 9.4832685e-07;

% Values run from point 0 at the bottom to point 40 at the top.

% Liquid temperature, degrees C
T_C = [
    45.50320831; 42.75539758; 40.72383735; 39.22307351; 38.11508784; 37.2974269;
    36.69418849; 36.24923384; 35.92107965; 35.67909202; 35.5006595; 35.36909773;
    35.2720988; 35.20058487; 35.14786135; 35.10899169; 35.08033594; 35.05921035;
    35.04363625; 35.03215485; 35.02369067; 35.01745081; 35.01285076; 35.00945959;
    35.0069596; 35.0051166; 35.00375794; 35.00275634; 35.00201795; 35.00147361;
    35.00107232; 35.00077649; 35.00055841; 35.00039763; 35.00027911; 35.00019174;
    35.00012732; 35.00007984; 35.00004483; 35.00001902; 35];

% Liquid volume flow, m3/h
VL = [
    82.70416795; 82.07803934; 81.61720649; 81.27964165; 81.03227046; 80.84983538;
    80.71530484; 80.61610761; 80.54296785; 80.48904294; 80.44928608; 80.41997546;
    80.39836665; 80.38243608; 80.37069175; 80.36203366; 80.35565083; 80.35094535;
    80.34747644; 80.34491914; 80.34303389; 80.34164408; 80.34061951; 80.33986419;
    80.33930737; 80.33889688; 80.33859426; 80.33837118; 80.33820672; 80.33808548;
    80.3379961; 80.33793021; 80.33788163; 80.33784583; 80.33781943; 80.33779997;
    80.33778562; 80.33777504; 80.33776725; 80.3377615; 80.33775726];

% Hydroxide concentration, mol/m3
COH = [
    123.9815932; 350.7065015; 520.0710613; 646.1393857; 739.736135; 809.1032239;
    860.4419165; 898.3988047; 926.4406596; 947.1458482; 962.4275473; 973.7029278;
    982.0204256; 988.1549631; 992.6789109; 996.0148182; 998.4745137; 1000.288054;
    1001.625135; 1002.610906; 1003.337657; 1003.873441; 1004.268433; 1004.559628;
    1004.774301; 1004.93256; 1005.04923; 1005.13524; 1005.198646; 1005.24539;
    1005.279849; 1005.305253; 1005.323981; 1005.337787; 1005.347964; 1005.355468;
    1005.360999; 1005.365077; 1005.368083; 1005.370299; 1005.371932
];

% Liquid density, kg/m3
rhoL = [
    1040.276319; 1040.207472; 1040.146486; 1040.073423; 1040.000152; 1039.946785;
    1039.907794; 1039.87924; 1039.858293; 1039.842906; 1039.831594; 1039.823271;
    1039.817144; 1039.812632; 1039.809308; 1039.806859; 1039.805055; 1039.803725;
    1039.802745; 1039.802023; 1039.80149; 1039.801098; 1039.800808; 1039.800595;
    1039.800438; 1039.800322; 1039.800236; 1039.800173; 1039.800127; 1039.800093;
    1039.800067; 1039.800049; 1039.800035; 1039.800025; 1039.800018; 1039.800012;
    1039.800008; 1039.800005; 1039.800003; 1039.800001; 1039.8
];

% Liquid viscosity, Pa s
muL = [
    0.0006525109514; 0.0007180703524; 0.0007691539018; 0.0008096723861; 0.0008414104228; 0.0008652035841;
    0.0008829592468; 0.000896165833; 0.0009059654075; 0.0009132242754; 0.0009185943351; 0.0009225633754;
    0.0009254949147; 0.0009276590697; 0.0009292561289; 0.000930434375; 0.0009313034642; 0.0009319444212;
    0.0009324170786; 0.0009327656; 0.0009330225726; 0.000933212036; 0.0009333517211; 0.0009334547039;
    0.0009335306267; 0.000933586599; 0.0009336278629; 0.0009336582833; 0.0009336807096; 0.0009336972424;
    0.0009337094305; 0.0009337184157; 0.0009337250396; 0.0009337299227; 0.0009337335226; 0.0009337361764;
    0.0009337381328; 0.0009337395751; 0.0009337406383; 0.0009337414222; 0.000933742
];

% Liquid surface tension, N/m
sigmaL = [
    0.07037922352; 0.07085143758; 0.07119900813; 0.07145310792; 0.07163891131; 0.07177596931;
    0.07187705312; 0.07195159603; 0.07200656195; 0.07204708977; 0.07207697065; 0.07209900089;
    0.07211524269; 0.07212721675; 0.07213604436; 0.07214255226; 0.07214734998; 0.07215088692;
    0.07215349438; 0.07215541662; 0.07215683371; 0.07215787839; 0.07215864853; 0.07215921628;
    0.07215963483; 0.07215994338; 0.07216017085; 0.07216033854; 0.07216046216; 0.07216055329;
    0.07216062047; 0.07216067; 0.07216070651; 0.07216073343; 0.07216075327; 0.0721607679;
    0.07216077868; 0.07216078663; 0.07216079249; 0.07216079681; 0.0721608
];

% The same 40-segment grid as in Excel.
Y = Yin * (Yout / Yin).^((0:40) / 40);

%% Calculate each case
caseNumbers = (0:12)';             % case 0 is the normal calculation
H = zeros(13, 1);

for k = 1:13
    caseNumber = caseNumbers(k);

    % Start each case with normal values. Multiplying by 1 changes nothing.
    gasFactor = 1;
    liquidFactor = 1;
    kineticFactor = 1;
    henryFactor = 1;
    D = D0;

    % Change only the quantity being tested.
    if caseNumber == 1
        gasFactor = 0.8;          % gas coefficient 20% lower
    elseif caseNumber == 2
        gasFactor = 1.2;          % gas coefficient 20% higher
    elseif caseNumber == 3
        liquidFactor = 0.75;      % liquid coefficient 25% lower
    elseif caseNumber == 4
        liquidFactor = 1.25;      % liquid coefficient 25% higher
    elseif caseNumber == 5
        kineticFactor = 0.6;      % reaction constant 40% lower
    elseif caseNumber == 6
        kineticFactor = 1.4;      % reaction constant 40% higher
    elseif caseNumber == 7
        henryFactor = 0.92;       % Henry constant 8% lower
    elseif caseNumber == 8
        henryFactor = 1.08;       % Henry constant 8% higher
    elseif caseNumber == 9
        gasFactor = 0.8;          % all four lower values together
        liquidFactor = 0.75;
        kineticFactor = 0.6;
        henryFactor = 0.92;
    elseif caseNumber == 10
        D = 1.3;                 % larger diameter
    elseif caseNumber == 11
        gasFactor = 0.8;          % all four lower values, larger diameter
        liquidFactor = 0.75;
        kineticFactor = 0.6;
        henryFactor = 0.92;
        D = 1.3;
    end

    A = pi * D^2 / 4;

    for j = 1:41
        T = T_C(j) + 273.15;
        B = VL(j) / A;
        uL = B / 3600;
        uG = nI * (1 + Y(j)) * R * T / (P * A);
        CG = Y(j) / (1 + Y(j)) * P / (R * T);

        % Gas-side coefficient.
        kGa = gasFactor * 4.37 * uG^0.651 * B^0.137;

        % Liquid-side coefficient.
        DCl = 1.48e-9 * (T / 293) * (0.001002 / muL(j));
        DOH = 5.3e-9 * (T / 298) * (0.00089 / muL(j));
        aCH = 135 * B^0.110;
        Re = rhoL(j) * uL / (muL(j) * aCH);
        Fr = uL^2 * aCH / 9.81;
        We = rhoL(j) * uL^2 / (aCH * sigmaL(j));
        Sc = muL(j) / (rhoL(j) * DCl);
        Sh = 0.207 * Re^0.798 * Fr^(-0.563) * We^0.511 * Sc^0.528;
        kL = liquidFactor * Sh * DCl * aCH;
        kLa = kL * aCH;

        % Kinetics, Henry's constant and Hatta number.
        k2 = kineticFactor * Akin * exp(-Ea / (R * T));
        Henry = henryFactor * 0.054 * exp(3200 * (1 / T - 1 / 298));
        HSI = Henry * 1000 / 101325;
        m = 1 / (HSI * R * T);
        Ha = sqrt(k2 * COH(j) * DCl) / kL;

        % Repeat until the interface concentration stops changing.
        CGi = CG / 2;
        for iteration = 1:1000
            CLi = CGi / m;
            E0 = 1 + DOH * COH(j) / (2 * DCl * CLi);

            if E0 < 0.1 * Ha
                E = E0;
            elseif E0 > 2 * Ha
                E = Ha / tanh(Ha);
            else
                E = 1 + (E0 - 1) * (1 - exp(-(sqrt(1 + Ha^2) - 1) / (E0 - 1)));
            end

            CGnew = kGa * CG / (kGa + E * kLa / m);
            if abs(CGnew - CGi) < 1e-10 * CG
                break
            end
            CGi = (CGi + CGnew) / 2;
        end

        % Overall resistance and the height integrand.
        RG = 1 / kGa;
        RL = m / (E * kLa);
        if caseNumber == 12
            RL = 0;              % case 12 ignores liquid resistance
        end
        KGa = 1 / (RG + RL);
        I(j) = 1 / (KGa * CG);
    end

    % Add the heights of the 40 segments, as in the report.
    for j = 1:40
        dz = (nI / A) * (Y(j) - Y(j+1)) * (I(j) + I(j+1)) / 2;
        H(k) = H(k) + dz;
    end
end

%% Results
% Excel's comparison table stores heights to four decimal places.
Hrounded = round(H, 4);
change = 100 * (Hrounded / Hrounded(1) - 1);
results = [caseNumbers, H, change];

whatChanged = [
    "kGae -20%"
    "kGae +20%"
    "kL -25%"
    "kL +25%"
    "k2 -40%"
    "k2 +40%"
    "Henry constant -8%"
    "Henry constant +8%"
    "Cases 1, 3, 5 and 7 together"
    "D = 1.3 m"
    "Case 9 at D = 1.3 m"
    "Liquid-side resistance left out (RL = 0)"
];

fprintf('\nDesign case: H = %.3f m at D = %.4f m\n\n', H(1), D0);
fprintf('%4s  %-43s  %7s  %9s\n', 'Case', 'What was changed', 'H (m)', 'Change');
fprintf('-----------------------------------------------------------------------\n');
for r = 1:12
    fprintf('%4d  %-43s  %7.3f  %+8.1f%%\n', r, whatChanged(r), H(r+1), change(r+1));
    if r == 8
        fprintf('-----------------------------------------------------------------------\n');
    end
end
