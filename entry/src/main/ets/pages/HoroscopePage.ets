import calculateHoroscope from '../utils/Utils';
import { triggerHaptic } from '../utils/Utils';
import { IHoroscope } from '../model/Horoscope';
import { sendDailyHoroscopeNotification } from '../utils/Notification';
import { SWIPER_PAGE } from './SwiperPage';
import Logger from '../utils/Logger';

export const HOROSCOPE_PAGE = 'HoroscopePage';

@Builder
export function HoroscopePageBuilder() {
  HoroscopePage();
}

@Component
export struct HoroscopePage {
  @Consume('NavPathStack') private pageStack: NavPathStack;
  @State months: Array<string> = [
    'January', 'February', 'March', 'April', 'May', 'June', 'July',
    'August', 'September', 'October', 'November', 'December'
  ];
  @State selectedMonth: string = 'January';
  @State selectedDay: number = 1;
  @State days: Array<number> = this.getDaysInMonth('January');
  @State yourHoroscope: IHoroscope = {} as IHoroscope

  getDaysInMonth(month: string): Array<number> {
    const monthIndex = this.months.indexOf(month);
    const year = new Date().getFullYear();
    const daysInMonth = new Date(year, monthIndex + 1, 0).getDate();

    const daysArray: Array<number> = [];
    for (let i = 1; i <= daysInMonth; i++) {
      daysArray.push(i);
    }
    return daysArray;
  }

  build() {
    NavDestination() {
      Column() {
        Text('✨How was the sky when you were born✨')
          .fontWeight(FontWeight.Bolder)
          .fontColor(Color.White)
          .fontSize(16)
          .width('100%')
          .textAlign(TextAlign.Center)
          .padding({ left: 16, right: 16 })

        Row() {
          Select(this.months.map(month => {
            return {
              value: month
            } as SelectOption;
          }))
            .margin({ right: 4 })
            .optionWidth(100)
            .font({ size: 16 })
            .optionFont({ size: 14 })
            .selectedOptionBgColor(Color.Gray)
            .selectedOptionFontColor('#FFD73B')
            .selectedOptionFont({ size: 16 })
            .value(this.selectedMonth)
            .height(48) // Minimum touch target size
            .onSelect((index: number) => {
              this.selectedMonth = this.months[index];
              this.days = this.getDaysInMonth(this.selectedMonth);
              triggerHaptic();

              if (this.selectedDay > this.days.length) {
                this.selectedDay = 1;
              }

              calculateHoroscope(this.selectedDay, this.selectedMonth).then((result: IHoroscope) => {
                this.yourHoroscope = result;
              });
            });

          Select(this.days.map(day => {
            return {
              value: day.toString()
            } as SelectOption;
          }))
            .value(this.selectedDay.toString())
            .optionWidth(60)
            .optionFont({ size: 14 })
            .font({ size: 16 })
            .selectedOptionBgColor(Color.Gray)
            .selectedOptionFontColor('#FFD73B')
            .height(48) // Minimum touch target size
            .onSelect((index: number) => {
              this.selectedDay = this.days[index];
              triggerHaptic();
              calculateHoroscope(this.selectedDay, this.selectedMonth).then((result: IHoroscope) => {
                this.yourHoroscope = result;
              });
            });

        }.margin({ top: 20, bottom: 20 })
        .alignItems(VerticalAlign.Center)

        if (this.yourHoroscope.sign !== undefined) {
          Text('You are:')
            .margin({ bottom: 5 })
            .fontColor(Color.White)

          Button() {
            Text(`✨ ${this.yourHoroscope.sign} ✨`)
              .fontWeight(FontWeight.Bold)
              .fontSize(18)
              .fontColor('#FFD73B')
          }
          .type(ButtonType.Capsule)
          .backgroundColor('#1A1A1A') // Dark background for the button
          .padding({ left: 16, right: 16, top: 8, bottom: 8 })
          .minHeight(48) // Minimum touch target size
          .onClick(async () => {
            triggerHaptic();
            AppStorage.setOrCreate('zodiac', this.yourHoroscope.sign);
            sendDailyHoroscopeNotification(this.yourHoroscope.sign);
            this.pageStack.pushPathByName(SWIPER_PAGE, this.yourHoroscope)
          })
        }
      }
      .backgroundImage($r('app.media.stars'), ImageRepeat.NoRepeat) // Changed repeat
      .backgroundImageSize(ImageSize.Cover)
      .height('100%')
      .width('100%')
      .padding({ top: 40, bottom: 40, left: 16, right: 16 }) // Safe areas for circular screens
      .backgroundColor(Color.Black);
    }
    .width('100%')
    .height('100%')
    .hideTitleBar(true)
    .hideBackButton(true)
    .onAppear(() => {
        calculateHoroscope(this.selectedDay, this.selectedMonth).then((result: IHoroscope) => {
          this.yourHoroscope = result;
        });
    })
  }
}
