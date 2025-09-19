% Чистый генератор LoRa-чирпа для анализа спектра

function [t, chirp] = LoRa_Chirp_Generator(BW, SF, Fs, duration)
    % BW      - ширина полосы (Гц)
    % SF      - spreading factor (целое, 7-12)
    % Fs      - частота дискретизации (Гц)
    % duration- длительность одного символа (сек)

    t = 0:1/Fs:duration-1/Fs;                  % Временной вектор
    T = duration;                              % Длительность символа
    phase = 2 * pi * ( -BW/2 * t + BW/(2*T) * t.^2 ); % Фаза LoRa-чирпа
    chirp = exp(1j * phase);                   % Комплексный чирп-сигнал
end