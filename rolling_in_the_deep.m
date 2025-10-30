fs = 44100;  % частота дискретизации

notes = struct();
notes.G4 = 392.00;
notes.F4 = 349.23;
notes.D4b = 311.13;
notes.C4 = 261.63;
notes.A4b = 466.16;
notes.D4 = 293.66;
notes.C3 = 130.81;
notes.G3 = 196;

melody_notes = {'G4', 'G4', 'F4', 'D4b', 'C4', 'C4', ...
    'G4', 'G4','F4','D4b','C4','G4','A4b','F4','F4', ...
    'D4b','C4','C4','D4b','D4b','D4b','D4','C4','C4'};

durations = [ ...
    800, 1000, 200, 200, 400, 800, 400, 400, 400, 800, 1200, ...
    400, 400, 320, 320, 320, 320, 320, 200, 320, 200, 320, 200, 800];

melody = [];

for k = 1:length(melody_notes)
    name_note = melody_notes{k};
    if isfield(notes, name_note)
        freqs = notes.(name_note);
    end
    t = 0:1/fs:durations(k)/1000 - 1/fs;
    tone = sin(2*pi*freqs*t);
    melody = [melody, tone];
end

audio = audioplayer(melody, fs);
play(audio);
audiowrite('rolling_in_the_deep.wav', melody, fs);
song_spectre = fft(melody);
amp = abs(song_spectre);
N = length(amp);
freq = (0:floor(N/2))*(fs/N);
amp = 10*log10(amp(1:floor(N/2)+1));

figure;
plot(freq, amp);
title("Амплитудный спектр");
xlabel("Частота, Гц");
ylabel("Амплитуда,dB");

