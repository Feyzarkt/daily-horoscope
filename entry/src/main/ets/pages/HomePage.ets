import { HOROSCOPE_PAGE } from './HoroscopePage';

export const HOME_PAGE = 'HomePage';

@Builder
export function HomePageBuilder() {
  HomePage();
}
@Component
struct HomePage {
  @Consume('NavPathStack') private pageStack: NavPathStack;

  build() {
    NavDestination() {
      Column() {
        Text('Daily Horoscope App🔮✨')
          .fontWeight(FontWeight.Bolder)
          .fontColor('#FFD73B')
          .fontSize(20)
          .width('100%')
          .textAlign(TextAlign.Center)
          .margin({bottom:16})
        Text('Enable notifications to see your daily comment each morning!')
          .margin(({left:16, right:16}))
          .textAlign(TextAlign.Center)
          .fontColor(Color.White)
          .fontSize(16)

        Button('Start Now')
          .type(ButtonType.Capsule)
          .backgroundColor('#FFD73B')
          .fontColor(Color.Black)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 24 })
          .width('80%')
          .height(48) // Minimum touch target
          .onClick(() => {
            this.pageStack.pushPathByName(HOROSCOPE_PAGE, null);
          })
      }
      .justifyContent(FlexAlign.Center)
      .backgroundImage($r('app.media.stars'), ImageRepeat.NoRepeat)
      .backgroundImageSize(ImageSize.Cover)
      .height('100%')
      .width('100%')
      .backgroundColor(Color.Black)
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height('100%')
    .hideTitleBar(true)
    .hideBackButton(true)
  }
}
