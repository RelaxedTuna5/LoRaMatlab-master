% LoRa_Analytic — генерация аналитического LoRa-чирпа, создание I/Q диаграммы

function [t, s_complex, I, Q] = LoRa_Analytic(BW, SF, Fs, duration, phi, plotFlag)
    % BW      — ширина полосы (Гц)
    % SF      — spreading factor
    % Fs      — частота дискретизации (Гц)
    % duration— длительность одного чирпа (сек)
    % phi     — начальная фаза (рад)
    % plotFlag— если true — строить график

    t = 0:1/Fs:duration-1/Fs;                  % Временной вектор (сек)
    T = duration;                              % Длительность чирпа
    phase = 2 * pi * ( -BW/2 * t + BW/(2*T) * t.^2 ) + phi; % Фаза LoRa-чирпа

    I = cos(phase);                            % Синфазная составляющая (I)
    Q = sin(phase);                            % Квадратурная составляющая (Q)
    s_complex = I + 1j * Q;                    % Комплексный сигнал

    if nargin > 5 && plotFlag                  % Если требуется — строим график I/Q
        figure; clf;
        plot(t*1e3, I, 'b', t*1e3, Q, 'r');
        xlabel('Time (ms)');
        ylabel('Voltage (V)');
        legend('I (In-phase)', 'Q (Quadrature)');
        title('LoRa I/Q Components');
        grid on;
    end
end