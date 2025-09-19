% LoRa_Probabilistic — моделирование вероятности ошибки по битам (BER) для LoRa

function [EbN0dB_vec, BER_vec] = LoRa_Probabilistic(SF, BW, Fs, EbN0dB_vec, nTrials)
% SF          — spreading factor
% BW          — ширина полосы (Гц)
% Fs          — частота дискретизации (Гц)
% EbN0dB_vec  — вектор значений Eb/N0 (дБ)
% nTrials     — число испытаний для статистики

    msgLen = 100;                        % Длина случайного сообщения (бит)
    BER_vec = zeros(size(EbN0dB_vec));   % Вектор для хранения результатов BER

    % Перебор всех значений Eb/N0
    for idx = 1:length(EbN0dB_vec)
        errors = 0;
        EbN0_dB = EbN0dB_vec(idx);
        for k = 1:nTrials
            message = randi([0 1], 1, msgLen); % Генерируем случайное сообщение
            duration = msgLen / Fs;
            [~, s_complex, ~, ~] = LoRa_Analytic(BW, SF, Fs, duration, 0, false); % Генерация LoRa-сигнала
            s_complex = s_complex(1:msgLen); % Длина сигнала равна длине сообщения
            noise_power = 10^(-EbN0_dB/10);  % Вычисление мощности шума
            noise = sqrt(noise_power/2)*(randn(size(s_complex)) + 1j*randn(size(s_complex))); % Генерация AWGN
            r = s_complex + noise;           % Суммируем сигнал и шум
            decoded = real(r) > 0;           % Простейшая демодуляция (threshold)
            errors = errors + sum(decoded ~= message); % Считаем ошибки
        end
        BER_vec(idx) = errors/(nTrials*msgLen); % Вычисляем BER
        disp(['BER at Eb/N0 = ' num2str(EbN0_dB) ' dB: ' num2str(BER_vec(idx))]);
    end

    % Построение графика BER
    figure(5); clf;
    semilogy(EbN0dB_vec, BER_vec, 'o-','LineWidth',2);
    grid on;
    xlabel('Eb/N0 (dB)');
    ylabel('Bit Error Rate (BER)');
    title('LoRa BER vs Eb/N0');
end