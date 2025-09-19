% Строит энергетический спектр любого комплексного LoRa-сигнала

function LoRa_Spectrum(signal, Fs, BW)
    % signal - комплексный LoRa-сигнал (чирп)
    % Fs     - частота дискретизации
    % BW     - ширина полосы (Гц)

    N = length(signal);                        % Количество отсчетов
    win = hann(N)';                           % Окно Ханна для сглаживания спектра
    S = fftshift(fft(signal .* win));         % Быстрое преобразование Фурье (FFT), сдвиг нуля в центр
    P = abs(S).^2 / N;                        % Мощность спектра
    P = P / max(P);                           % Нормировка по максимуму
    f = Fs*(-0.5:1/N:0.5-1/N);                % Вектор частот

    figure; clf;
    plot(f/1e3, 10*log10(P));                 % График мощности в дБ
    xlim([-BW/2 BW/2]/1e3);                   % Ограничение по ширине полосы
    xlabel('Frequency (kHz)');
    ylabel('Power (dB)');
    title('Energy Spectrum of LoRa Chirp');
    grid on;
end