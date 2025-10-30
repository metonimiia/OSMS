clear; close all;

f = 261;%максимальная частота
Fs = 100000;%изначальная  частота дискретизации
t = 0:1/Fs:2.5;%временная ось 1 сек
y = signal(t,f);%мой сигнал


figure;%строим график исходного сигнала
plot(t,y);
xlabel('время');
ylabel('амплитуда');
grid on;
title('Исходный сигнал');
samples_o = signal(t,f);
zvuk = audioplayer(samples_o,Fs);
play(zvuk);

ppf_o = my_fft(samples_o);
N = length(ppf_o);
ampl_o = abs(ppf_o)/N;
freq_o = (0:N-1)*(Fs/N);
figure;
stem(freq_o, ampl_o, 'LineWidth', 1.5);
xlim([0 20]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр сигнала');
grid on;


Fs_min = f * 2;%теорема котельникова, минимальная частота дискретизации
t_min = 0:1/Fs_min:1;
samples = signal(t_min,f);%записываем семплы

figure;%график с мин частотой дискретизации
plot(t_min,samples,'-o');
xlabel('Время');
ylabel('Амплитуда');
grid on;
title('Дискретизированный сигнал по Котельникову');

ppf = my_fft(samples);%Прямое преобразование Фурье
N = length(ppf);
ampl_min = abs(ppf)/N;%берем положительную амплитуду
freq_min = (0:N-1)*(Fs_min/N);

figure;
stem(freq_min, ampl_min, 'LineWidth', 1.5);
xlim([0 Fs_min/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр сигнала');
grid on;

memory = 16 * (length(samples)-1);%Расчет памяти(1 семпл = 16 байт, т.к число комплексное)
fprintf("Объём памяти для минимальной частоты дискретизации = %.f Байт\n",memory);

%Восстановленный сигнал по Котельникову
figure;
plot(t, y, 'b');
hold on;
plot(t_min, samples,'r--');
xlabel('Время');
ylabel('Амплитуда');
grid on;
legend('Оригинальный сигнал', 'Восстановленный по отсчётам F_min');
title('Сравнение исходного и восстановленного сигналов');

Fs_x4 = Fs_min * 4;%увеличиваем частоту дискретизации в 4 раза
t_x4 = 0:1/Fs_x4:1;
samples_x4 = signal(t_x4,f);

figure;
plot(t_x4,samples_x4,'-o');
xlabel('Время');
ylabel('Амплитуда');
grid on;
title('Дискретизированный сигнал(дискретизация х4)');

ppf_x4 = my_fft(samples_x4);%Прямое преобразование Фурье
N_x4 = length(ppf_x4);
ampl_x4 = abs(ppf_x4)/N_x4;%берем положительную амплитуду
freq_x4 = (0:N_x4-1)*(Fs_x4/N_x4);

figure;
stem(freq_x4, ampl_x4, 'LineWidth', 1.5);
xlim([0 Fs_x4/2]);
xlabel('Частота, Гц');
ylabel('Амплитуда');
title('Спектр сигнала (x4)');
grid on;

memory_x4 = 16 * (length(samples_x4)-1);%Расчет памяти(1 семпл = 16 байт, т.к число комплексное)
fprintf("Объём памяти для частоты дискретизации увеличенной в 4 раза = %.f Байт\n",memory_x4);

%Восстановленный сигнал для дискретизированного в 4 раза
figure;
plot(t,y, 'b');
hold on;
plot(t_x4, samples_x4, 'r--');
xlabel('Время');
ylabel('Амплитуда');
grid on;
legend('Оригинальный сигнал', 'Восстановленный Fs_x4)');
title('Сравнение исходного и восстановленного сигналов');

function y = signal(t,f)%функция сигнала
    y = 6*cos(2*pi*f*t + pi/13);
end

function spectrum =  my_fft(samples)%функция ППФ
    N = length(samples);
    spectrum = zeros(N,1);
    for freq = 1 : N
        sum = 0;
        for n = 1 : N
            sum = sum + samples(n) * exp(-1i * 2*pi*(freq-1)*(n-1)/N);
        end
        spectrum(freq) = sum;
    end
end
