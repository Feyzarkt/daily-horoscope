import { IHoroscope } from '../model/Horoscope';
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

interface SignMapping {
  sign: string;
  startMonth: number;
  startDay: number;
}

export default async function calculateHoroscope(selectedDay: number, selectedMonth: string): Promise<IHoroscope> {
  const viewModel: HoroscopeViewModel = new HoroscopeViewModel()
  const horoscopeList: IHoroscope[] = await viewModel.listHoroscopes()
  const monthIndex = months.indexOf(selectedMonth);

  const signData: SignMapping[] = [
    { sign: 'Capricorn', startMonth: 11, startDay: 22 }, // Dec 22
    { sign: 'Aquarius', startMonth: 0, startDay: 20 },   // Jan 20
    { sign: 'Pisces', startMonth: 1, startDay: 19 },    // Feb 19
    { sign: 'Aries', startMonth: 2, startDay: 21 },     // Mar 21
    { sign: 'Taurus', startMonth: 3, startDay: 20 },    // Apr 20
    { sign: 'Gemini', startMonth: 4, startDay: 21 },    // May 21
    { sign: 'Cancer', startMonth: 5, startDay: 21 },    // Jun 21
    { sign: 'Leo', startMonth: 6, startDay: 23 },      // Jul 23
    { sign: 'Virgo', startMonth: 7, startDay: 23 },     // Aug 23
    { sign: 'Libra', startMonth: 8, startDay: 23 },     // Sep 23
    { sign: 'Scorpio', startMonth: 9, startDay: 23 },   // Oct 23
    { sign: 'Sagittarius', startMonth: 10, startDay: 22 } // Nov 22
  ];

  let foundSign = 'Capricorn';
  for (let i = 0; i < signData.length; i++) {
    const current: SignMapping = signData[i];
    const nextIndex: number = (i + 1) % signData.length;
    const next: SignMapping = signData[nextIndex];

    if (monthIndex === current.startMonth && selectedDay >= current.startDay) {
      foundSign = current.sign;
      break;
    }
    if (monthIndex === next.startMonth && selectedDay < next.startDay) {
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
