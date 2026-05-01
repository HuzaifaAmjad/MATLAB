%original crossover frequency
f0=100;                  
omega0=2*pi*f0;         
%Q values  
Q_val=[0.5 0.8 0.3];
for k=1:length(Q_val)
 Q0=Q_val(k);
 den=[1 omega0/Q0 omega0^2];
 numL=[omega0^2];
 numH=[1 0 0];
 HL=tf(numL,den);
 HH=tf(numH,den);
 fprintf('For f0=%.1f Hz and Q0=%.1f\n',f0,Q0)
 fprintf('Low pass filter poles and zeros:\n')
 zpk(HL)
 fprintf('High pass filter poles and zeros:\n')
 zpk(HH)
%pole-zero plots
 figure
 subplot(1,2,1)
 pzmap(HL)
 grid on
 title(['Low pass pole Zero map,Q=',num2str(Q0)])
 subplot(1,2,2)
 pzmap(HH)
 grid on
 title(['High pass pole zero map,Q=',num2str(Q0)])
%bode plots
 figure
 bode(HL,HH)
 grid on
 legend('Low-pass H_L(s)','High-pass H_H(s)')
 title(['Bode plot,f0=',num2str(f0),'Hz,Q=',num2str(Q0)])
%step responses
 figure
 step(HL,HH)
 grid on
 legend('Low pass H_L(s)','High pass H_H(s)')
 title(['Step Response,f0=',num2str(f0),'Hz,Q=',num2str(Q0)])
%impulse responses
 figure
 impulse(HL,HH)
 grid on
 legend('Low pass H_L(s)','High pass H_H(s)')
 title(['Impulse Response,f0=',num2str(f0),'Hz,Q=',num2str(Q0)])
end
%ack to Q0=0.5 and change f0 to higher frequency
f0=500;
omega0=2*pi*f0;
Q0=0.5;
den=[1 omega0/Q0 omega0^2];
numL=[omega0^2];
numH=[1 0 0];
HL=tf(numL,den);
HH=tf(numH,den);
fprintf('Higher frequency case: f0=%.1f Hz and Q0=%.1f\n',f0,Q0)
fprintf('Low pass filter poles and zeros:\n')
zpk(HL)
fprintf('High pass filter poles and zeros:\n')
zpk(HH)
figure
subplot(1,2,1)
pzmap(HL)
grid on
title('Low pass pole zero map,f0=500Hz,Q=0.5')
subplot(1,2,2)
pzmap(HH)
grid on
title('High pass pole zero map,f0=500Hz,Q=0.5')
figure
bode(HL,HH)
grid on
legend('Low pass H_L(s)','High-pass H_H(s)')
title('Bode Plot,f0=500Hz,Q=0.5')
figure
step(HL,HH)
grid on
legend('Low pass H_L(s)','High pass H_H(s)')
title('Step Response,f0=500Hz,Q=0.5')
figure
impulse(HL,HH)
grid on
legend('Low pass H_L(s)','High pass H_H(s)')
title('Impulse Response,f0=500Hz,Q=0.5')