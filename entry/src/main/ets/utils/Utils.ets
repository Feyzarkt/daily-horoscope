import { IHoroscope, Horoscope } from '../model/Horoscope';
import { HoroscopeViewModel } from '../viewmodel/HoroscopeViewModel';
import { common } from '@kit.AbilityKit';
import { notificationManager } from '@kit.NotificationKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { vibrator } from '@kit.SensorServiceKit';
import Logger from './Logger';

const TAG: string = '[PublishOperation]';

const months: Array<string> = [
  'January', 'February', 'March', 'April', 'May', 'June', 'July',
  'August', 'September', 'October', 'November', 'December'
];

export default async function calculateHoroscope(selectedDay: number, selectedMonth: string): Promise<IHoroscope> {
  const viewModel: HoroscopeViewModel = new HoroscopeViewModel()
  const horoscopeList: IHoroscope[] = await viewModel.listHoroscopes()
  const monthIndex = months.indexOf(selectedMonth);

  // Using the Horoscope model class to map signs to their start dates
  const signData: Horoscope[] = [
    new Horoscope('December', 22, 'Capricorn', '', ''),
    new Horoscope('January', 20, 'Aquarius', '', ''),
    new Horoscope('February', 19, 'Pisces', '', ''),
    new Horoscope('March', 21, 'Aries', '', ''),
    new Horoscope('April', 20, 'Taurus', '', ''),
    new Horoscope('May', 21, 'Gemini', '', ''),
    new Horoscope('June', 21, 'Cancer', '', ''),
    new Horoscope('July', 23, 'Leo', '', ''),
    new Horoscope('August', 23, 'Virgo', '', ''),
    new Horoscope('September', 23, 'Libra', '', ''),
    new Horoscope('October', 23, 'Scorpio', '', ''),
    new Horoscope('November', 22, 'Sagittarius', '', '')
  ];

  let foundSign = 'Capricorn';
  for (let i = 0; i < signData.length; i++) {
    const current: Horoscope = signData[i];
    const nextIndex: number = (i + 1) % signData.length;
    const next: Horoscope = signData[nextIndex];

    const currentMonthIndex = months.indexOf(current.month);
    const nextMonthIndex = months.indexOf(next.month);

    if (monthIndex === currentMonthIndex && selectedDay >= current.startDay) {
      foundSign = current.sign;
      break;
    }
    if (monthIndex === nextMonthIndex && selectedDay < next.startDay) {
      foundSign = current.sign;
      break;
    }
  }

  const result: IHoroscope | undefined = horoscopeList.find(h => h.sign === foundSign);
  return result || {} as IHoroscope;
}

export function triggerHaptic(duration: number = 50): void {
  try {
    vibrator.startVibration({ type: 'time', duration: duration }, { usage: 'physicalFeedback' });
  } catch (err) {
    Logger.error('Haptic feedback failed', err);
  }
}

export async function getPermission(context: common.UIAbilityContext): Promise<void> {
  notificationManager.isNotificationEnabled().then((data: boolean) => {
    if (!data) {
      notificationManager.requestEnableNotification(context).then(() => {
        Logger.info( TAG, `[ANS] requestEnableNotification success`);
      }).catch((err : BusinessError) => {
        if (1600004 === err.code) {
          Logger.error( TAG, `[ANS] requestEnableNotification refused, code is ${err.code}, message is ${err.message}`);
        } else {
          Logger.error( TAG, `[ANS] requestEnableNotification failed, code is ${err.code}, message is ${err.message}`);
        }
      });
    }
  }).catch((err : BusinessError) => {
    Logger.error( TAG, `isNotificationEnabled fail, code is ${err.code}, message is ${err.message}`);
  });
}
