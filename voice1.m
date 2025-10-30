clear;close all;

[y, Fs] = audioread('voice.wav');%считываем файл
N = length(y);
fprintf("Количество отсчётов = %.f\n",N);
T = N/Fs;
t = (0:N-1)/Fs;%ось времени
fprintf("Длительность = %.f сек\n",T);
zvuk = audioplayer(y,Fs);

Fs_my = N/3.01;%частота дискретизации моя
fprintf("Частота дискретизации = %.f\n",Fs_my);

y1 = downsample(y,40);%прореживаем в 40 раз
Fs_down = Fs/40;%прореженная частота дискретизации
t1 = (0:length(y1)-1)/Fs_down;%ось времени для прореженного
zvuk1 = audioplayer(y1,Fs_down);
    
figure;
subplot(2,1,1);
plot(t, y);
xlabel('Время, с');
ylabel('Амплитуда');
title('Оригинальный аудиосигнал');
grid on;

subplot(2,1,2);
plot(t1, y1);
xlabel('Время, с');
ylabel('Амплитуда');
title('Прореженный сигнал в 40 раз');
grid on;

%ППФ для оригинального и прореженного
ppf_orig = fft(y);
ppf_down = fft(y1);

N = length(ppf_orig);
N_down = length(ppf_down);
f_orig = (0:N-1)*(Fs/N);%частотная ось для оригинала
f_down = (0:N_down-1)*(Fs_down/N_down);%частотная ось для прореженного

amp_orig = abs(ppf_orig)/N;
amp_down = abs(ppf_down)/N_down;

%График спектров
figure;
subplot(2,1,1);
plot(f_orig, amp_orig);
xlim([0 Fs/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр оригинального сигнала');
grid on;

subplot(2,1,2);
plot(f_down, amp_down);
xlim([0 Fs_down/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр прореженного сигнала');
grid on;

bits5 = 3;
[yq3, err3] = quantovanie(y, bits5);
Yq3 = fft(yq3);
amp3 = abs(Yq3)/length(Yq3);
f3 = (0:length(Yq3)-1)*(Fs/length(Yq3));

bits6 = 4;
[yq4, err4] = quantovanie(y, bits6);
Yq4 = fft(yq4);
amp4 = abs(Yq4)/length(Yq4);
f4 = (0:length(Yq4)-1)*(Fs/length(Yq4));

bits5 = 5;
[yq5, err5] = quantovanie(y, bits5);
Yq5 = fft(yq5);
amp5 = abs(Yq5)/length(Yq5);
f5 = (0:length(Yq5)-1)*(Fs/length(Yq5));

bits6 = 6;
[yq6, err6] = quantovanie(y, bits6);
Yq6 = fft(yq6);
amp6 = abs(Yq6)/length(Yq6);
f6 = (0:length(Yq6)-1)*(Fs/length(Yq6));

figure;
subplot(2,2,1);
plot(f3, amp3);
xlim([0 Fs/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр при 3-бит АЦП');
grid on;

subplot(2,2,2);
plot(f4, amp4);
xlim([0 Fs/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр при 4-бит АЦП');
grid on;

subplot(2,2,3);
plot(f5, amp5);
xlim([0 Fs/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр при 5-бит АЦП');
grid on;

subplot(2,2,4);
plot(f6, amp6);
xlim([0 Fs/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр при 6-бит АЦП');
grid on;

fprintf('\nСредняя ошибка квантования:\n');
fprintf('  3 бита: %.6f\n', err3);
fprintf('  4 бита: %.6f\n', err4);
fprintf('  5 бит:  %.6f\n', err5);
fprintf('  6 бит:  %.6f\n', err6);

function [yq, err_q] = quantovanie(y, bits)
    % Определяем диапазон значений
    y_norm = (y - min(y)) / (max(y) - min(y)); % нормируем в диапазон [0, 1]
    levels = 2^bits;% Количество уровней квантования
    yq = round(y_norm * (levels - 1)); % Квантование (округление)
    yq = (yq / (levels - 1)) * (max(y) - min(y)) + min(y);    % Возвращаем обратно в диапазон исходного сигнала
    err = y - yq; %ошибка квантования
    err_q = mean(abs(err));%средняя ошибка
end
